# One Bit Is All You Need, And You Ain't Got It

[Read the PDF](one-bit-is-all-you-need-and-you-aint-got-it.pdf) · [Markdown manuscript](one-bit-is-all-you-need-and-you-aint-got-it.md) · [Replay the experiments](../clients/shear/README.md) · [Claim ledger](../CLAIMS.md#adding-zero-before-taking-a-square-root)

## Print

With Python 3, Pandoc, XeLaTeX and the four DejaVu Sans Mono faces installed, run this from the root of Underhand

```sh
python3 scripts/reading_copy.py
```

The PDF is written beside the Markdown. The [renderer](../scripts/reading_copy.py) uses the [Landfall settings from Swirl](https://github.com/Protonk/swirl/blob/a5cc061bc49aebe942b2e85aeb806a79004d7ddf/papers/reading_copy.py). Put `xelatex` on the path. If TeX cannot find the font files, set `OSFONTDIR` to their directory.
