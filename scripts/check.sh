#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
if [ -f sources/yang-mills.pdf ]; then
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum -c sources/SHA256SUMS
    else
        shasum -a 256 -c sources/SHA256SUMS
    fi
fi
lake build
lake env leanchecker -v Underhand.Delay
lake env leanchecker -v Underhand.Cutoffs
lake env leanchecker -v Underhand.Span
lake env leanchecker -v Underhand.Differences
lake env leanchecker -v Underhand.Windows
lake env leanchecker -v Underhand.Arithmetic
lake env leanchecker -v Underhand.WindowWords
lake env leanchecker -v Underhand.Lift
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
    python3 controls.py
    python3 windows.py
    python3 covers.py
    python3 precision/windows.py
    python3 precision/alongside.py
    python3 precision/returns.py
    python3 ../visits/03/clock.py
    python3 ../visits/03/rulers.py
else
    echo "Skipping exact controls because Python 3 was not found."
fi
