"""Offline integrity checks for this research archive. No network or writes.

--receipts also requires the OpenTimestamps Python library. Bitcoin chain
membership is a separate check, e.g. with ots verify and a local full node.
"""
from argparse import ArgumentParser
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re


BASE = Path(__file__).resolve().parent


def check(ok, *message):
    if not ok:
        raise ValueError(" ".join(map(str, message)))


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def manifest(path):
    listed = set()
    for line in path.read_text().splitlines():
        h, name = line.split("  ", 1)
        p = (path.parent / name).resolve()
        check(path.parent in p.parents, "External path in", path)
        check(p not in listed and digest(p) == h, "Bad digest or repeated file", p)
        listed.add(p)
    return listed


def header(hdr):
    raw = bytes.fromhex(hdr["header_hex"])
    check(len(raw) == 80, "Invalid header length")
    hh = sha256(sha256(raw).digest()).digest()[::-1].hex()
    check(hh == hdr["block_hash"], "Header hash", hh)
    check(raw[36:68][::-1].hex() == hdr["merkle_root"], "Merkle root", hh)
    tm = int.from_bytes(raw[68:72], "little")
    check(datetime.fromtimestamp(tm, timezone.utc).isoformat() == hdr["block_time_utc"],
          "Block time", hh)
    exp, mantissa = raw[75], int.from_bytes(raw[72:75], "little")
    check(3 <= exp <= 32 and 0 < mantissa < (1 << 23), "Target encoding", hh)
    target = mantissa << (8 * (exp - 3))
    check(int(hh, 16) <= target <= 65535 << 208, "Header proof of work", hh)


def proof(path, record, headers):
    from opentimestamps.core.timestamp import DetachedTimestampFile
    from opentimestamps.core.op import OpSHA256
    from opentimestamps.core.serialize import StreamDeserializationContext
    from opentimestamps.core.notary import BitcoinBlockHeaderAttestation, PendingAttestation
    from bitcoin.core import CBlockHeader

    with path.open("rb") as f:
        ts = DetachedTimestampFile.deserialize(StreamDeserializationContext(f))
    check(ts.file_hash_op == OpSHA256() and ts.file_digest.hex() == record["sha256"],
          "Receipt digest", path)
    heights, pending = set(), False
    for msg, att in ts.timestamp.all_attestations():
        if isinstance(att, BitcoinBlockHeaderAttestation):
            raw = bytes.fromhex(headers[str(att.height)]["header_hex"])
            att.verify_against_blockheader(msg, CBlockHeader.deserialize(raw))
            heights.add(att.height)
        if isinstance(att, PendingAttestation):
            pending = True
    check((heights or pending) and sorted(heights) == record["block_heights"],
          "Attestations", path)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--receipts", action="store_true", help="replay all detached proofs")
    args = parser.parse_args()
    root = manifest(BASE / "SHA256SUMS")
    index = BASE / "index.json"
    archived = {p for p in (BASE / "archive").rglob("*") if p.is_file()}
    check(root == archived | {index}, "Root manifest coverage")
    data = json.loads(index.read_text())
    headers = data["bitcoin_headers"]
    for ht, hdr in headers.items():
        check(str(hdr["height"]) == ht, "Height mismatch")
        header(hdr)

    documents, seen, direct = {}, set(), 0
    for batch, b in data["batches"].items():
        folder = BASE / b["folder"]
        report = json.loads((folder / "report.json").read_text())
        m = folder / "SHA256SUMS"
        entries = manifest(m)
        check(entries == {p for p in folder.rglob("*") if p.is_file()
                          and not (p.parent == folder and
                                   (p.name in {"report.json", "SHA256SUMS"} or p.suffix == ".ots"))},
              "Batch coverage", batch)
        check(digest(m) == b["manifest_sha256"] == report["manifest_sha256"],
              "Batch digest", batch)
        check(report["checked_at_utc"] == b["last_check_utc"], "Checked time", batch)
        for hdr in report["headers"]:
            check(headers[str(hdr["height"])] == hdr, "Report header", batch)
        receipts = set()
        count = 0
        for item in report["proofs"]:
            f = folder / item["file"]
            r = folder / (item["file"] + ".ots")
            check(f in entries | {m} and r not in receipts, "Unknown or repeated file", f)
            check(digest(f) == item["sha256"] and digest(r) == item["proof_sha256"],
                  "Proof list", f)
            receipts.add(r)
            count += bool(item["block_heights"])
            check(all(str(h) in headers for h in item["block_heights"]), "Unknown height", f)
            if args.receipts:
                proof(r, item, headers)
            if f == m:
                check(item["block_heights"] == b["heights"], "Manifest attestation", batch)
            else:
                documents[f] = (batch, item["block_heights"])
        check(receipts == set(folder.glob("*.ots")) and
              len(receipts) == b["files"] == report["file_count"], "Receipt coverage", batch)
        check(count == b["confirmed"] == report["bitcoin_proof_count"], "Counts", batch)
    prior = BASE / data["batches"]["B01"]["folder"] / "prior"
    for e in data["editions"]:
        pdf, tex = BASE / e["pdf"], BASE / e["tex"]
        check(pdf.with_suffix(".tex") == tex, "Source name", pdf)
        check(digest(pdf) == e["pdf_sha256"] and digest(tex) == e["tex_sha256"],
              "Edition digests", pdf)
        check(documents[pdf] == (e["batch"], e["block_heights"]) and
              documents[tex][0] == e["batch"], "Edition receipts", pdf)
        check(pdf not in seen and tex not in seen, "Repeated edition", pdf)
        seen.update((pdf, tex))
        direct += bool(e["block_heights"])
        if e["historical_digest"]:
            old = prior / (e["paper"] + "-v" + str(e["version"]) + ".sha256")
            expected = {digest(f) + "  " + e["paper"] + f.suffix for f in (pdf, tex)}
            check(set(old.read_text().splitlines()) == expected, "Original frozen digest", pdf)
            check(digest(old.with_suffix(".tex")) == digest(tex), "Original source", pdf)
    check(seen == set(documents), "Incomplete edition list")
    check({p for p in seen if p.suffix == ".pdf"} == set((BASE / "archive").rglob("*.pdf")),
          "Unlisted PDF")
    readme = (BASE / "README.md").read_text()
    for e in data["editions"]:
        check(e["pdf_sha256"] in readme and e["pdf"] in readme and e["tex"] in readme,
              "README entry", e["pdf"])
    for f in BASE.glob("*.md"):
        for link in re.findall(r"\]\(([^)]+)\)", f.read_text()):
            if "://" not in link and not link.startswith("#"):
                check((BASE / link.split("#")[0]).exists(), "Missing local link", link)
    print(len(data["editions"]), "PDF and TeX pairs checked.", direct,
          "PDFs with individual Bitcoin block attestations.")
    print("Receipt operations replayed." if args.receipts else
          "Pass --receipts to replay receipt operations.")
    print("Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.")


if __name__ == "__main__":
    main()
