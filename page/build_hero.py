"""Insert the header scene (page/hero.html) at the top of docs/previous.html, with numbers from docs/sales.json."""
import collections
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def main():
    d = json.loads((ROOT / "docs/sales.json").read_text())
    V = d["variants"]
    rev, hours, pizza = collections.Counter(), collections.Counter(), collections.Counter()
    qty = 0
    for p, q, h in zip(d["p"], d["q"], d["h"]):
        name, _, cat, price = V[p]
        rev[cat] += price * q
        hours[h] += q
        pizza[name] += price * q
        qty += q
    data = {
        "rev": {k: round(v, 2) for k, v in rev.items()},
        "total": round(sum(rev.values()), 2),
        "qty": qty,
        "orders": len(set(d["o"])),
        "hours": sorted(hours.items()),
        "top": pizza.most_common(1)[0],
        "bottom": pizza.most_common()[-1],
    }
    block = (ROOT / "page/hero.html").read_text().replace("__HERO__", json.dumps(data))
    idx = ROOT / "docs/previous.html"
    s = re.sub(r"\n?<!--HEADER-->.*?<!--/HEADER-->\n?", "\n", idx.read_text(), flags=re.S)
    j = s.index(">", s.index("<body")) + 1
    idx.write_text(s[:j] + "\n<!--HEADER-->\n" + block + "\n<!--/HEADER-->\n" + s[j:])
    print("hero inserted", data["total"], data["qty"], data["orders"])


if __name__ == "__main__":
    main()
