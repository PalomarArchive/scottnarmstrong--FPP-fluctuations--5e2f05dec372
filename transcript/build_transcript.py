#!/usr/bin/env python3
"""build_transcript.py OUTDIR: scrubbed, readable and raw copies of the GPT-6.3-Astra Codex session (tmux "FPP")
that produced the FPP papers. Snapshot of the session files as they are now (the session is still open).

Scrubbing: encrypted fields are dropped (opaque ciphertext: reasoning, compaction state) and compaction records keep
only their metadata (their history is a copy of earlier records); e-mail addresses and anything shaped like a key
or token are replaced; the outputs of commands that read local credential or machine configuration files (~/.ssh,
the account launcher, account settings, auth files) are replaced by a note. Nothing else is changed in the raw log.
The readable rendering keeps every message, reasoning summary and command, and truncates long command outputs
(the raw log has them in full)."""
import json, re, sys, os, hashlib, lzma, datetime

SRC = ['/home/scott/.codex/sessions/2026/12/12/rollout-2026-12-12T15-13-50-01a26ad1-4b79-7f90-bb7e-e4154f2e9bef.jsonl',
       '/home/scott/.codex/sessions/2026/12/13/rollout-2026-12-13T04-08-18-01a26d96-54f2-7da1-a37a-bc69b6207720.jsonl']
OUT = sys.argv[1]
os.makedirs(OUT + '/readable', exist_ok=True)

EMAIL = re.compile(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}')
SECRETS = [re.compile(p) for p in (r'sk-ant-[A-Za-z0-9_-]{16,}', r'sk-[A-Za-z0-9_-]{20,}', r'gh[pousr]_[A-Za-z0-9]{30,}',
           r'github_pat_[A-Za-z0-9_]{30,}', r'AKIA[0-9A-Z]{16}', r'Bearer\s+[A-Za-z0-9._-]{20,}',
           r'eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]+',
           r'-----BEGIN [A-Z ]*PRIVATE KEY-----[\s\S]*?-----END [A-Z ]*PRIVATE KEY-----')]
SENSITIVE_CMD = re.compile(r'\.ssh\b|\.local/bin/ai-account|ai-accounts/[^ ]*/(settings|auth|credentials)|auth\.json|'
                           r'\.credentials|cli_auth|\.netrc|\.git-credentials')
REDACTED_OUT = '[output redacted by the repository owner: it listed local credential or machine configuration files]'
stats = {'emails': 0, 'secrets': 0, 'outputs_redacted': 0, 'reasoning_blobs_dropped': 0}


KEEP_EMAILS = {'git@github.com', 'noreply@anthropic.com', 'noreply@github.com'}


def drop_encrypted(o):
    if isinstance(o, dict):
        out = {}
        for k, v in o.items():
            if 'encrypted' in k and isinstance(v, str):
                stats['reasoning_blobs_dropped'] += 1
                continue
            out[k] = drop_encrypted(v)
        return out
    if isinstance(o, list):
        return [drop_encrypted(x) for x in o]
    return o


def scrub(s):
    def em(m):
        if m.group() in KEEP_EMAILS:
            return m.group()
        stats['emails'] += 1
        return '[email redacted]'
    s = EMAIL.sub(em, s)
    for r in SECRETS:
        s, n = r.subn('[secret redacted]', s)
        stats['secrets'] += n
    return s


def scrub_obj(o):
    if isinstance(o, str):
        return scrub(o)
    if isinstance(o, list):
        return [scrub_obj(x) for x in o]
    if isinstance(o, dict):
        return {k: scrub_obj(v) for k, v in o.items()}
    return o


# pass 1: which tool calls read sensitive files
sensitive = set()
for f in SRC:
    for line in open(f, encoding='utf-8'):
        d = json.loads(line); p = d.get('payload') or {}
        if d.get('type') == 'response_item' and p.get('type') in ('custom_tool_call', 'function_call'):
            s = p.get('input') or p.get('arguments') or ''
            if SENSITIVE_CMD.search(s if isinstance(s, str) else json.dumps(s)):
                sensitive.add(p.get('call_id'))

# pass 2: raw scrubbed JSONL (xz) + readable markdown
os.makedirs(OUT + '/raw', exist_ok=True)
_total = sum(os.path.getsize(f) for f in SRC)
NPARTS = 3   # raw parts of comparable size, each well under GitHub's 50 MB warning
class _Split:
    def __init__(self):
        self.n = 0; self.k = 0; self.h = None
    def write(self, line):
        if self.h is None or (self.k < NPARTS and self.n >= self.k * _total * 0.9 / NPARTS):
            if self.h: self.h.close()
            self.k += 1
            self.h = lzma.open(f'{OUT}/raw/astra-fpp-session.part{self.k}.jsonl.xz', 'wt', encoding='utf-8', preset=9)
        self.h.write(line); self.n += len(line.encode('utf-8'))
    def close(self):
        self.h.close()
raw = _Split()
entries = []   # (timestamp, kind, text, source)
for idx, f in enumerate(SRC):
    tag = 'main' if idx == 0 else 'side'
    for line in open(f, encoding='utf-8'):
        d = json.loads(line); p = d.get('payload')
        if isinstance(p, dict):
            p = dict(p)
            if p.get('type') == 'reasoning' and 'encrypted_content' in p:
                p.pop('encrypted_content'); stats['reasoning_blobs_dropped'] += 1
            if p.get('type') in ('custom_tool_call_output', 'function_call_output') and p.get('call_id') in sensitive:
                p['output'] = REDACTED_OUT; stats['outputs_redacted'] += 1
            if d.get('type') == 'event_msg' and isinstance(p.get('item'), dict):
                it = p['item']
                if it.get('call_id') in sensitive and 'output' in it:
                    it = dict(it); it['output'] = REDACTED_OUT; p['item'] = it
            if d.get('type') == 'compacted':
                for k in ('replacement_history', 'replacement_history_metadata', 'retained_context'):
                    if k in p:
                        p[k] = '[omitted: copy of earlier records in this log]'
            d = dict(d); d['payload'] = p
        d = scrub_obj(drop_encrypted(d))
        d['_source'] = tag
        raw.write(json.dumps(d, ensure_ascii=False) + '\n')
        ts = (d.get('timestamp') or '')[:19].replace('T', ' ')
        if d.get('type') == 'compacted':
            if (p or {}).get('message'):
                entries.append((ts, 'compaction', scrub(p['message']), tag))
            continue
        if d.get('type') != 'response_item' or not isinstance(p, dict):
            continue
        t = p.get('type')
        if t == 'message':
            txt = '\n'.join(c.get('text', '') for c in p.get('content', []) if isinstance(c, dict))
            txt = scrub(txt)
            if p.get('role') == 'user':
                if re.fullmatch(r'\s*<(current_time_reminder|command_sessions)>.*', txt, re.S):
                    continue
                if txt.lstrip().startswith('<send_user_message_question_reply>'):
                    entries.append((ts, 'answer', txt, tag))
                elif re.match(r'\s*(<|# AGENTS\.md|Side conversation boundary)', txt):
                    entries.append((ts, 'context', txt, tag))
                else:
                    entries.append((ts, 'user', txt, tag))
            elif p.get('role') == 'assistant':
                entries.append((ts, 'assistant', txt, tag))
            else:
                entries.append((ts, 'context', txt, tag))
        elif t == 'reasoning':
            sm = '\n\n'.join(x.get('text', '') for x in (p.get('summary') or []) if isinstance(x, dict))
            if sm.strip():
                entries.append((ts, 'reasoning', scrub(sm), tag))
        elif t in ('custom_tool_call', 'function_call'):
            s = p.get('input') or p.get('arguments') or ''
            entries.append((ts, 'call', (p.get('name') or '') + '\n' + scrub(s if isinstance(s, str) else json.dumps(s)), tag))
        elif t in ('custom_tool_call_output', 'function_call_output'):
            o = p.get('output')
            if isinstance(o, list):
                o = '\n'.join(x.get('text', '') for x in o if isinstance(x, dict))
            o = scrub(o if isinstance(o, str) else json.dumps(o))
            entries.append((ts, 'output', o, tag))
raw.close()

# render
LIMIT_OUT, LIMIT_CALL, PART = 3000, 6000, 900_000
def fence(s):
    return '````text\n' + s.replace('````', "'```'") + '\n````\n'
blocks = []
for ts, kind, txt, tag in entries:
    side = ' (side conversation)' if tag == 'side' else ''
    if kind == 'user':
        blocks.append((ts, kind, f'\n---\n\n### Scott{side} — {ts} UTC\n\n{txt}\n'))
    elif kind == 'answer':
        blocks.append((ts, 'user', f'\n---\n\n### Scott answers Astra\'s question{side} — {ts} UTC\n\n' + fence(txt)))
    elif kind == 'context':
        blocks.append((ts, kind, f'\n<details><summary>Context added by the Codex harness{side} — {ts}</summary>\n\n' + fence(txt) + '\n</details>\n'))
    elif kind == 'assistant':
        blocks.append((ts, kind, f'\n#### Astra{side} — {ts} UTC\n\n{txt}\n'))
    elif kind == 'reasoning':
        blocks.append((ts, kind, f'\n<details><summary>Reasoning summary — {ts}</summary>\n\n{txt}\n\n</details>\n'))
    elif kind == 'call':
        s = txt if len(txt) <= LIMIT_CALL else txt[:LIMIT_CALL] + f'\n… [{len(txt) - LIMIT_CALL} more characters in the raw log]'
        blocks.append((ts, kind, f'\n*Tool call — {ts}*\n\n' + fence(s)))
    elif kind == 'output':
        s = txt if len(txt) <= LIMIT_OUT else txt[:LIMIT_OUT] + f'\n… [{len(txt) - LIMIT_OUT} more characters in the raw log]'
        blocks.append((ts, kind, '<details><summary>Output</summary>\n\n' + fence(s) + '\n</details>\n'))
    elif kind == 'compaction':
        blocks.append((ts, kind, f'\n<details><summary>Context compaction summary — {ts}</summary>\n\n{txt}\n\n</details>\n'))
    else:
        blocks.append((ts, kind, f'\n*{kind} — {ts}*\n\n{txt}\n'))
blocks.sort(key=lambda b: b[0])
parts, cur, size = [], [], 0
for b in blocks:
    if size + len(b[2].encode()) > PART and cur:
        parts.append(cur); cur, size = [], 0
    cur.append(b); size += len(b[2].encode())
if cur:
    parts.append(cur)
index = []
for i, part in enumerate(parts, 1):
    name = f'part-{i:03d}.md'
    first_user = next((b[2] for b in part if b[1] == 'user' and 'answers Astra' not in b[2]), '')
    fu = re.sub(r'\s+', ' ', re.sub(r'^.*?UTC\n\n', '', first_user, flags=re.S)).strip()[:140]
    nav = (f'[index](README.md)' + (f' · [previous](part-{i-1:03d}.md)' if i > 1 else '') +
           (f' · [next](part-{i+1:03d}.md)' if i < len(parts) else ''))
    with open(f'{OUT}/readable/{name}', 'w', encoding='utf-8') as g:
        g.write(f'# Astra session, part {i} of {len(parts)} ({part[0][0]} – {part[-1][0]} UTC)\n\n{nav}\n')
        g.write(''.join(b[2] for b in part))
        g.write(f'\n\n---\n\n{nav}\n')
    index.append((name, part[0][0], part[-1][0], sum(1 for b in part if b[1] == 'user' and 'answers Astra' not in b[2]), fu))
with open(f'{OUT}/readable/README.md', 'w', encoding='utf-8') as g:
    g.write('# Astra session: readable transcript\n\n| part | from (UTC) | to (UTC) | messages from Scott | first message from Scott in the part |\n|---|---|---|---|---|\n')
    for name, a, b, n, fu in index:
        g.write(f'| [{name}]({name}) | {a} | {b} | {n} | {fu.replace("|", "/")} |\n')
users = sum(1 for e in entries if e[1] == 'user')
answers = sum(1 for e in entries if e[1] == 'answer')
print(json.dumps({'entries': len(entries), 'parts': len(parts), 'user_messages': users, 'answers': answers,
                  'first': entries[0][0] if entries else None, 'last': max(e[0] for e in entries), **stats,
                  'sensitive_calls': len(sensitive)}, indent=1))
