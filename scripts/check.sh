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
cd clients
lake build
lake env lean Audit.lean
lake env leanchecker -v Appointments
lake env leanchecker -v TwoReadings
