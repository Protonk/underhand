#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
python3 -m unittest -v clients.tabanrng.test_tabanrng
python3 -m clients.tabanrng.draw --check
python3 -m clients.shear.thirds
python3 -m clients.shear.circuit
cd clients
python3 shear/check.py
python3 street/street.py
python3 ../visits/04/check.py
python3 controls.py
python3 windows.py
python3 covers.py
python3 precision/windows.py
python3 precision/alongside.py
python3 precision/returns.py
python3 precision/last_place.py
python3 ../visits/03/clock.py
python3 ../visits/03/rulers.py
