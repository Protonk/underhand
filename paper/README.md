# One Bit Is All You Need, And You Ain't Got It

[Paper (PDF)](one-bit-is-all-you-need-and-you-aint-got-it.pdf) · [Manuscript](one-bit-is-all-you-need-and-you-aint-got-it.md) · [TeX source](one-bit-is-all-you-need-and-you-aint-got-it.tex) · [Source ZIP](one-bit-is-all-you-need-and-you-aint-got-it.zip) · [Library guide](../LIBRARY.md) · [Print](#print)

## Will there be another move?

With Git and [Elan](https://github.com/leanprover/elan) installed, run

```sh
git clone https://github.com/Protonk/underhand.git
cd underhand
lake -d finite build
lake -d finite env lean forays/Cuts.lean
```

The first two lines give the table in [The two cuts](one-bit-is-all-you-need-and-you-aint-got-it.md#15-the-two-cuts), followed by the switches that can move, numbered from zero.

```text
some ("101101", "110110", [2, 5])
some ("101010", "111111", [])
```

Open [Cuts.lean](../forays/Cuts.lean). The next two lines admit the same three pieces in two different ways. In one case the answer is `none`. Where could you cut the first pair to admit the third piece?

For a sheet of your own, save this as `Try.lean` in the root of the checkout and run `lake -d finite env lean Try.lean`.

```lean
import Underhand.Finite.Join
open Underhand.Circuit

#eval places (atB true ++ atB false)
#eval places (atB true) ++ places (atB false)
#check two_need_comparison
#check three_need_no_comparison
```

The first calculation joins the switches. The second joins the reports. In [the proofs](../Underhand/Finite/Join.lean) the person answering gets just the reports. For two pieces we give that person the complete repeating films. For three pieces we can throw the reports away. Try four. Or let [the first clerk see his neighbours](../forays/ThirdMove.lean).

## Find a calculation

Each name in the middle column can follow `import`. The [finite sources](../Underhand/Finite) run with the commands above. For the two imports without `Finite`, run `lake build` and `lake env lean Try.lean` from the root instead. The [ledger](../CLAIMS.md) records the hypotheses and the extent of the proofs.

| In the paper | Lean import | A place to begin |
| --- | --- | --- |
| [The age of a motion](one-bit-is-all-you-need-and-you-aint-got-it.md#1-the-age-of-a-motion) · [Two circles](one-bit-is-all-you-need-and-you-aint-got-it.md#2-two-circles) | [`Underhand.Finite.Shear`](../Underhand/Finite/Shear.lean) | Ask `vanishes` about address 1 at depth 1 on each graduation. Give `terms` the signs of (1), with `true` for plus. |
| [The first neglected term](one-bit-is-all-you-need-and-you-aint-got-it.md#3-the-first-neglected-term) through [What date have we found?](one-bit-is-all-you-need-and-you-aint-got-it.md#5-what-date-have-we-found) | [`Underhand.Finite.Shear`](../Underhand/Finite/Shear.lean) | [Keep the dates or keep the speeds](../forays/Appointments.lean). The roots and integrals are rationally enclosed for finite polynomials. The estimate for an infinite tail is on paper. |
| [The adjustment of the zero](one-bit-is-all-you-need-and-you-aint-got-it.md#6-the-adjustment-of-the-zero) · [Two black semicircles](one-bit-is-all-you-need-and-you-aint-got-it.md#7-two-black-semicircles) | [`Underhand.Finite.Lengths`](../Underhand/Finite/Lengths.lean) | [Change two numbers](../forays/Lengths.lean). `report` sees the initial phase. `margin` sees only the lengths and a proposed journey. |
| [The price of the third reading](one-bit-is-all-you-need-and-you-aint-got-it.md#8-the-price-of-the-third-reading) | [`Underhand.Lengths`](../Underhand/Lengths.lean) | Over the reals, `Semicircles.folded` gives (8) on a single fold. `Semicircles.identify` takes the common ordering of the two arcs as a hypothesis. |
| §8 on a grid | [`Underhand.Finite.Grid`](../Underhand/Finite/Grid.lean) | `Lengths.report_fits` proves (8) from `report`. Try [half a cell](../forays/HalfCell.lean) and compare the best discrepancies with and without equal first readings. |
| [The remaining sign](one-bit-is-all-you-need-and-you-aint-got-it.md#9-the-remaining-sign) through [Where shall we put the answer?](one-bit-is-all-you-need-and-you-aint-got-it.md#11-where-shall-we-put-the-answer) | [`Underhand.Finite.Observation`](../Underhand/Finite/Observation.lean) | Also import `Underhand.Finite.Shear`. Try `compatible` with `Shear.terms` as the record. Restrict the list to [correct inscriptions](../clients/shear/check.py) and try again. |
| [The vacant place](one-bit-is-all-you-need-and-you-aint-got-it.md#12-the-vacant-place) · [The two cuts](one-bit-is-all-you-need-and-you-aint-got-it.md#15-the-two-cuts) | [`Underhand.Finite.Join`](../Underhand/Finite/Join.lean) | `moves`, `cut`, `join`, `tape`. [What can the clerk answer?](../forays/Cuts.lean) |
| [The last place](one-bit-is-all-you-need-and-you-aint-got-it.md#12a-the-last-place) | [`Underhand.Finite.LastPlace`](../Underhand/Finite/LastPlace.lean) | Try `sweep false 2500 (2510,2490)` and change the first entry to 2490. [Let both clerks read first](../clients/precision/last-place.md). |
| [Which end of the film?](one-bit-is-all-you-need-and-you-aint-got-it.md#13-which-end-of-the-film) · [The dissenting clerk](one-bit-is-all-you-need-and-you-aint-got-it.md#14-the-dissenting-clerk) | [`Underhand.Finite.Circuit`](../Underhand/Finite/Circuit.lean) · [`Underhand.Circuit`](../Underhand/Circuit.lean) | `inv`, `hand`, `quiet_iff`, `Walk.more` work with Lean alone. The second import adds the clock congruences and bounds. |
| [The roads at the join](one-bit-is-all-you-need-and-you-aint-got-it.md#16-the-roads-at-the-join) · [The account at the office](one-bit-is-all-you-need-and-you-aint-got-it.md#17-the-account-at-the-office) | [`Underhand.Finite.Office`](../Underhand/Finite/Office.lean) | [Send one letter](../forays/Office.lean). Give `recover` only the counts at the office. |

For the [signed zeros](../clients/shear/README.md#add-zero), [choice of roads and the fourth reading](../clients/shear/thirds.md), and [Dido’s receipts](../clients/shear/circuit.py), see the [C and Python experiments](../clients/shear/README.md). In §§16–17 freeze the occupations at the join before counting roads. The operator proof for those streets is in [The roads at the join](one-bit-is-all-you-need-and-you-aint-got-it.md#16-the-roads-at-the-join).

## Print

The [source ZIP](one-bit-is-all-you-need-and-you-aint-got-it.zip) contains one TeX file at its root. The [compiled PDF](one-bit-is-all-you-need-and-you-aint-got-it.pdf) is separate. To check the source on its own, unzip it in an empty directory and run `pdflatex one-bit-is-all-you-need-and-you-aint-got-it.tex` twice to resolve the table references.

Edit the Markdown. Cite each table in the paragraph above it and put a caption beginning with `**Table 1.**` (or the next number) below it. The renderer turns these into LaTeX references and captions. To regenerate the TeX and ZIP from the root of Underhand, you need only Python 3 and Pandoc.

```sh
python3 scripts/reading_copy.py --tex-only
```

Run `python3 scripts/reading_copy.py --check` to compare the TeX and the contents of the ZIP with fresh Pandoc output without writing anything. This edition uses Pandoc 3.12.1. Other versions may supply a different template.

To rebuild all three files, put `xelatex` on the path and install the four DejaVu Sans Mono faces.

```sh
python3 scripts/reading_copy.py
```

The [renderer](../scripts/reading_copy.py) sends the same source to XeLaTeX for the reading copy, using the [Landfall settings from Swirl](https://github.com/Protonk/swirl/blob/a5cc061bc49aebe942b2e85aeb806a79004d7ddf/papers/reading_copy.py). If XeLaTeX cannot find the font files, set `OSFONTDIR` to their directory.
