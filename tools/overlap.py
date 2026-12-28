"""For a book whose text may not be copied, list every run of N or more words
that a tutorial .qmd shares with the chapter's text.

Usage: python3 -I tools/overlap.py <tutorial.qmd> <chapter.txt> [N, default 8]

<chapter.txt> is the chapter's web page reduced to text (see PROJECT-GUIDE.md,
"The source"). Code chunks, the YAML header, LaTeX math ($...$ and $$...$$),
and the titles of cited works (italic Markdown link text, [*Title*](url)) are
ignored, since notation and titles are not prose. A run inside quotation marks
is reported as QUOTED, which is fine for a short attributed quotation or an
article title; any other run is COPIED and must be restated in our own words.
"""
import re
import sys

qmd_path, txt_path = sys.argv[1], sys.argv[2]
n = int(sys.argv[3]) if len(sys.argv) > 3 else 8

LIGATURES = {"ﬀ": "ff", "ﬁ": "fi", "ﬂ": "fl", "ﬃ": "ffi", "ﬄ": "ffl"}


def words(text):
    for a, b in LIGATURES.items():
        text = text.replace(a, b)
    text = re.sub(r"-\s*\n\s*", "", text)          # hyphenation at line ends
    text = text.lower().replace("’", "'")
    return re.findall(r"[a-z0-9']+", text)


book = words(open(txt_path, encoding="utf-8", errors="replace").read())
grams = {tuple(book[i:i + n]) for i in range(len(book) - n + 1)}

qmd = open(qmd_path, encoding="utf-8").read()
body = re.sub(r"^---.*?^---", "", qmd, count=1, flags=re.S | re.M)
body = re.sub(r"^(`{3,}).*?^\1\s*$", "", body, flags=re.S | re.M)
body = re.sub(r"\$\$.*?\$\$", " ", body, flags=re.S)       # display math
body = re.sub(r"(?<!\\)\$[^$\n]+?(?<!\\)\$", " ", body)      # inline math
body = re.sub(r"\[\*[^\]]+\*\]", " ", body)                  # [*Title*](url)

hits = 0
for para in re.split(r"\n\s*\n", body):
    w = words(para)
    i = 0
    while i <= len(w) - n:
        if tuple(w[i:i + n]) in grams:
            j = i + n
            while j < len(w) and tuple(w[j - n + 1:j + 1]) in grams:
                j += 1
            run = " ".join(w[i:j])
            quoted = bool(re.search(r"[\"“][^\"”]*" + re.escape(w[i]) + r"[^\"”]*[\"”]",
                                    para.lower()))
            print(("QUOTED  " if quoted else "COPIED  ") + run)
            hits += 0 if quoted else 1
            i = j
        else:
            i += 1

print(f"\n{hits} copied run(s) of {n}+ words")
sys.exit(1 if hits else 0)
