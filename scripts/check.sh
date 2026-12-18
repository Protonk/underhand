#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
# Pandoc's standalone TeX template can change between releases.
if command -v python3 >/dev/null 2>&1 && command -v pandoc >/dev/null 2>&1 &&
    [ "$(pandoc --version | head -n 1)" = "pandoc 3.12.1" ]; then
    python3 scripts/reading_copy.py --check
else
    echo "Skipping the TeX comparison. It requires Python 3 and Pandoc 3.12.1."
fi
if [ -f sources/yang-mills.pdf ]; then
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum -c sources/SHA256SUMS
    else
        shasum -a 256 -c sources/SHA256SUMS
    fi
fi
lake -d finite build
lake -d finite env lean clients/OneBit.lean
for file in forays/*.lean; do
    lake -d finite env lean "$file"
done
lake build
for name in Circuit Grid Join LastPlace Lengths Observation Office Shear; do
    lake env leanchecker -v "Underhand.Finite.$name"
done
lake env leanchecker -v Underhand.Lengths
lake env leanchecker -v Underhand.Delay
lake env leanchecker -v Underhand.Cutoffs
lake env leanchecker -v Underhand.Span
lake env leanchecker -v Underhand.Differences
lake env leanchecker -v Underhand.Windows
lake env leanchecker -v Underhand.Arithmetic
lake env leanchecker -v Underhand.WindowWords
lake env leanchecker -v Underhand.Lift
lake env leanchecker -v Underhand.Circuit
cd clients
lake build
lake env lean Audit.lean
lake env leanchecker -v Appointments
lake env leanchecker -v TwoReadings
lake env leanchecker -v Deadlines
lake env leanchecker -v Periodic
lake env leanchecker -v Handoff
lake env leanchecker -v Marker
lake env leanchecker -v Sheets
if command -v python3 >/dev/null 2>&1; then
    ../scripts/experiments.sh
else
    echo "Skipping exact controls because Python 3 was not found."
fi
