"""Generate the paper's TeX source, submission ZIP and reading copy."""

import argparse
from hashlib import sha256
from io import BytesIO
import json
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory
from time import gmtime
from typing import NamedTuple
from zipfile import ZIP_DEFLATED, BadZipFile, ZipFile, ZipInfo


# The same clock as the first paper's pinned referee edition, including for SVGs.
PRINT_EPOCH = "1796747665"
MAIN_PAPER = Path(__file__).resolve().parents[1] / "paper/one-bit-is-all-you-need-and-you-aint-got-it.md"


def run(*command, data=None, env=None, cwd=None):
    result = subprocess.run(command, cwd=cwd, input=data, capture_output=True, env=env)
    if result.returncode:
        diagnostic = (result.stdout[-4000:] + result.stderr).decode(errors="replace")
        raise ValueError(f"{' '.join(command)}\n{diagnostic.strip()}")
    return result.stdout


def markdown_document(text):
    return json.loads(run("pandoc", "--from=markdown", "--to=json", "--fail-if-warnings",
                          data=text.encode()))


def pandoc_nodes(value):
    if isinstance(value, list):
        for child in value:
            yield from pandoc_nodes(child)
    elif isinstance(value, dict):
        yield value
        for child in value.values():
            yield from pandoc_nodes(child)


def set_title(doc, title, *, prefix=()):
    """Give the native article title its subtitle on the first paper's measure."""
    colon = next((i for i, word in enumerate(title)
                  if word["t"] == "Str" and word["c"].endswith(":")), None)
    if colon is not None:
        subtitle = title[colon + 1:]
        if subtitle and subtitle[0]["t"] == "Space":
            subtitle = subtitle[1:]
        doc["meta"]["subtitle"] = {"t": "MetaInlines", "c": [
            {"t": "RawInline", "c": ["latex", r"\parbox{.50\linewidth}{\centering "]},
            *subtitle, {"t": "RawInline", "c": ["latex", "}"]},
        ]}
        title = title[:colon + 1]
    if prefix:
        # The first thing printed in Which Way Is Out? is Eve's opening slip.
        title = [{"t": "RawInline", "c": ["latex", r"{\normalfont\normalsize "]},
                 *prefix, {"t": "RawInline", "c": ["latex", r"\par}"]}, *title]
    doc["meta"]["title"] = {"t": "MetaInlines", "c": title}


def print_figure(name, content, epoch):
    path = Path(name)
    if path.suffix.lower() == ".svg":
        content = run("rsvg-convert", "--format=pdf", data=content,
                      env={**os.environ, "SOURCE_DATE_EPOCH": epoch})
        path = path.with_suffix(".pdf")
    return str(path), content


def pdf_figures(figures, epoch):
    return dict(print_figure(name, content, epoch) for name, content in figures.items())


class PrintSource(NamedTuple):
    latex: bytes
    identity: str
    figures: dict


def latex_source(doc, figures, *, title, first_page=1, title_page=False):
    data = json.dumps(doc).encode()
    layout = []
    if first_page != 1:
        layout += ["-V", rf"header-includes=\AtBeginDocument{{\setcounter{{page}}{{{first_page}}}}}"]
    if title_page:
        layout += ["-V", "classoption=titlepage"]
    elif "title" in doc["meta"] and "date" not in doc["meta"]:
        # Keep the compact article heading, including the byline if supplied.
        byline = r"{\normalsize\@author\par}" if "author" in doc["meta"] else ""
        layout += ["-V", r"header-includes=\makeatletter\renewcommand{\@maketitle}{"
                         r"\begin{center}{\LARGE\@title\par}" + byline +
                         r"\end{center}\vspace{.5em}}\makeatother"]
    identity = sha256(data + " ".join(layout).encode()).hexdigest()[:32]
    tables = []
    if any(block["t"] == "Table" for block in doc["blocks"]):
        tables = [
            "-V", r"header-includes=\captionsetup[table]{font=small,labelfont=bf,labelsep=period,skip=3pt}",
            "-V", r"header-includes=\setlength{\LTpre}{5pt}\setlength{\LTpost}{1pt}",
            "-V", r"header-includes=\AtBeginEnvironment{longtable}{\small}",
        ]
    latex = run(
        "pandoc", "--from=json", "--to=latex", "--standalone", "--pdf-engine=xelatex", "--fail-if-warnings",
        "-V", "papersize=letter", "-V", "geometry=margin=0.85in", "-V", "fontsize=11pt",
        # Fix the paragraph spacing even when the host has the optional parskip package.
        "-V", "indent=true", "-V", r"header-includes=\setlength{\parindent}{0pt}"
              r"\setlength{\parskip}{6pt plus 2pt minus 1pt}",
        "-V", r"header-includes=\usepackage{float}",
        "-V", r"header-includes=\ifPDFTeX\DeclareUnicodeCharacter{2212}{\textminus}\fi",
        *tables,
        "-V", "monofont=DejaVuSansMono.ttf",
        "-V", "monofontoptions=Scale=0.85,BoldFont=DejaVuSansMono-Bold.ttf,"
              "ItalicFont=DejaVuSansMono-Oblique.ttf,BoldItalicFont=DejaVuSansMono-BoldOblique.ttf",
        "-V", "colorlinks=true", "-V", "urlcolor=blue", "-V", "linkcolor=blue", "-V", "filecolor=blue",
        "-V", f"title-meta={title}", "-V", f"pdf-trailer-id=<{identity}> <{identity}>", *layout, data=data,
    )
    return PrintSource(latex, identity, figures)


def typeset(paper, *, epoch=PRINT_EPOCH):
    environment = {**os.environ, "SOURCE_DATE_EPOCH": epoch, "FORCE_SOURCE_DATE": "1", "TZ": "UTC"}
    with TemporaryDirectory() as directory:
        for name, content in paper.figures.items():
            path = Path(directory) / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)
        # xdvipdfmx uses the input name in font subset tags; keep it reproducible.
        source = Path(directory) / f"paper-{paper.identity}.tex"
        source.write_bytes(paper.latex)
        for _ in range(2):
            run("xelatex", "-no-shell-escape", "-halt-on-error", "-interaction=nonstopmode",
                source.name, cwd=directory, env=environment)
        return source.with_suffix(".pdf").read_bytes()


def prepare_tables(text):
    """Keep GitHub's visible table numbers in step with LaTeX's counter."""
    paragraphs = text.split("\n\n")
    number = 0
    for i, paragraph in enumerate(paragraphs):
        if not re.match(r"^\|.*\|\n\|[ :|-]+\|\n", paragraph):
            continue
        number += 1
        name = f"Table {number}"
        caption = paragraphs[i + 1] if i + 1 < len(paragraphs) else ""
        prefix = f"**{name}.** "
        if not caption.startswith(prefix) or not caption[len(prefix):].strip():
            raise ValueError(f"Expected a caption starting with {prefix.strip()} after the table")
        ref = rf"Table\ \ref{{tab:{number}}}"
        intro, count = re.subn(rf"\b{name}\b", lambda _: ref, paragraphs[i - 1] if i else "")
        if not count:
            raise ValueError(f"Introduce {name} in the preceding paragraph")
        paragraphs[i - 1] = intro
        paragraphs[i + 1] = f"Table: {caption[len(prefix):]} {{#tab:{number}}}"
    return "\n\n".join(paragraphs)


def prepare_pages(text):
    """Use Martingale's unnumbered leaves on either side of the riddle."""
    boundary = "<!-- page break -->"
    notice = "[This Page IS Intentionally Left Blank]"
    leaves = text.split(boundary)
    for i, leaf in enumerate(leaves):
        content = leaf.strip()
        if content not in ("<!-- blank page -->", notice):
            continue
        layout = r"\thispagestyle{empty}\null"
        if content == notice:
            layout += r"\vfill\centerline{" + content + r"}\vfill\null"
        leaves[i] = "\n\n~~~{=latex}\n" + layout + "\n~~~\n\n"
    return boundary.join(leaves)


def prepare_paper(source, first_page=1):
    text = source.read_text(encoding="utf-8")
    if source.resolve() == MAIN_PAPER:
        text = prepare_tables(text)
    doc = markdown_document(prepare_pages(text))
    blocks = doc["blocks"]
    heading = next((i for i, b in enumerate(blocks) if b["t"] == "Header" and b["c"][0] == 1), None)
    title = ""
    if heading is not None:
        inlines = blocks[heading]["c"][2]
        title = "".join(word["c"] if word["t"] == "Str" else " " for word in inlines)
        if heading == 0:
            prefix = []
        elif heading == 1 and blocks[0]["t"] == "Para":
            prefix = blocks[0]["c"]
        else:
            raise ValueError(f"Unexpected material before the title in {source.name}")
        set_title(doc, inlines, prefix=prefix)
        del blocks[:heading + 1]

        # The signature immediately under the title also supplies the PDF author.
        if blocks and blocks[0]["t"] == "Para" and any(
                w["t"] == "Str" and "@" in w["c"] for w in blocks[0]["c"]):
            doc["meta"]["author"] = {"t": "MetaInlines", "c": blocks.pop(0)["c"]}

    # Let the closing paragraph finish. Set the final note like a footnote,
    # retaining its Markdown heading and inline emphasis in the source.
    if (len(blocks) >= 2 and blocks[-2]["t"] == "Header"
            and blocks[-2]["c"][1][0] == "acknowledgements" and blocks[-1]["t"] == "Para"):
        label, note = blocks[-2:]
        blocks[-2:] = [{"t": "Para", "c": [
            {"t": "RawInline", "c": ["latex", r"\begingroup\footnotesize "]},
            {"t": "Emph", "c": label["c"][2] + [{"t": "Str", "c": "."}]},
            {"t": "RawInline", "c": ["latex", r"\enspace "]},
            *note["c"],
            {"t": "RawInline", "c": ["latex", r"\par\endgroup"]},
        ]}]

    figures = {}
    for node in pandoc_nodes(blocks):
        if node.get("t") == "Figure":
            placement = node["c"][0][2]
            if not any(key == "latex-placement" for key, _ in placement):
                placement.append(["latex-placement", "H"])
        elif node.get("t") == "Image":
            attributes, _, target = node["c"]
            path = source.parent / target[0]
            # A shared drawing can live above the paper. Stage it inside the
            # print directory, including when two drawings have the same name.
            name = f"figures/{len(figures) + 1}-{path.name}"
            target[0], content = print_figure(name, path.read_bytes(), PRINT_EPOCH)
            figures[target[0]] = content
            if not any(key == "width" for key, _ in attributes[2]):
                attributes[2].append(["width", "100%"])
        elif node.get("t") == "RawBlock" and node["c"] == ["html", "<!-- page break -->"]:
            node["c"] = ["latex", r"\clearpage"]
    return latex_source(doc, figures, title=title, first_page=first_page)


def render_paper(source, first_page=1):
    return typeset(prepare_paper(source, first_page))


def source_zip(tex, paper):
    """Pack this self-contained article at the archive root, with a fixed date."""
    if paper.figures:
        raise ValueError("The submission now needs figure files. Include them at the ZIP root.")
    member = ZipInfo(tex.name, gmtime(int(PRINT_EPOCH))[:6])
    member.external_attr = 0o100644 << 16
    data = BytesIO()
    with ZipFile(data, "w") as archive:
        archive.writestr(member, paper.latex, compress_type=ZIP_DEFLATED)
    return data.getvalue()


def check_zip(path, tex, paper):
    # Different zlib releases can compress identical sources differently.
    try:
        with ZipFile(path) as archive:
            if archive.namelist() == [tex.name] and archive.read(tex.name) == paper.latex:
                return
    except (FileNotFoundError, BadZipFile):
        pass
    raise SystemExit(f"Rebuild {path.name} with --tex-only to include just the current TeX source.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--tex-only", action="store_true", help="write the source without running LaTeX")
    mode.add_argument("--check", action="store_true", help="check the source and paper ZIP without writing files")
    parser.add_argument("manuscript", nargs="?", type=Path, default=MAIN_PAPER)
    args = parser.parse_args()
    source = args.manuscript
    tex = source.with_suffix(".tex")
    archive = source.with_suffix(".zip") if source.resolve() == MAIN_PAPER else None
    paper = prepare_paper(source)
    if args.check:
        if not tex.is_file() or tex.read_bytes() != paper.latex:
            raise SystemExit(f"{tex.name} is missing or differs from the Pandoc output. "
                             "Check the Pandoc version in paper/README.md and rebuild with --tex-only.")
        if archive:
            check_zip(archive, tex, paper)
        return

    # Finish the requested builds before replacing any of the published copies.
    bundle = source_zip(tex, paper) if archive else None
    pdf = None if args.tex_only else typeset(paper)
    tex.write_bytes(paper.latex)
    if archive:
        archive.write_bytes(bundle)
    if pdf is not None:
        source.with_suffix(".pdf").write_bytes(pdf)


if __name__ == "__main__":
    main()
