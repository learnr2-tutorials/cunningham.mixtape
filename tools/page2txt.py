"""Reduce one chapter page of the book's web site to plain text, for overlap.py.

Usage: python3 -I tools/page2txt.py <chapter.html> <chapter.txt>

Keeps the text of the page's <main> element (prose, code, and captions), drops
scripts, styles, and SVG, and puts each block on its own line. Download the page
first, outside the package (see PROJECT-GUIDE.md, "The source").
"""
import html
import re
import sys

src, dst = sys.argv[1], sys.argv[2]
t = open(src, encoding="utf-8").read()
m = re.search(r"<main[^>]*>(.*)</main>", t, flags=re.S)
t = m.group(1) if m else t
t = re.sub(r"<script.*?</script>|<style.*?</style>|<svg.*?</svg>", "", t, flags=re.S)
t = re.sub(r"<(p|div|h[1-6]|li|pre|tr|br|figcaption|section)[^>]*>", "\n", t)
t = re.sub(r"<[^>]+>", "", t)
t = html.unescape(t)
t = re.sub(r"[ \t]+", " ", t)
t = re.sub(r"\n\s*\n+", "\n\n", t)
open(dst, "w", encoding="utf-8").write(t.strip() + "\n")
