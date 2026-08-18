#!/usr/bin/env bash
# Shell script to parse S&P 500 constituents CSV and output Company Name, Location, and Founding Year sorted by year.

URL="${1:-https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv}"

if ! command -v curl &> /dev/null; then
    echo "Error: curl is required." >&2
    exit 1
fi

PYTHON_BIN=""
if command -v python3 &> /dev/null; then
    PYTHON_BIN="python3"
elif command -v python &> /dev/null; then
    PYTHON_BIN="python"
else
    echo "Error: python is required." >&2
    exit 1
fi

curl -s "$URL" | "$PYTHON_BIN" -c '

import sys, csv, re

try:
    reader = csv.DictReader(sys.stdin)
    records = []
    for row in reader:
        company = row.get("Security", "").strip()
        location = row.get("Headquarters Location", "").strip()
        founded_raw = row.get("Founded", "").strip()
        
        # Extract earliest 4-digit year from Founded field (e.g. "2013 (1888)" -> 1888)
        years = re.findall(r"\b(1[0-9]{3}|20[0-9]{2})\b", founded_raw)
        year_num = min([int(y) for y in years]) if years else 9999
        
        records.append((year_num, company, location, founded_raw if founded_raw else "N/A"))

    records.sort(key=lambda x: (x[0], x[1]))

    header_comp = "COMPANY NAME"
    header_loc = "LOCATION"
    header_yr = "FOUNDING YEAR"
    
    print(f"{header_comp:<45} | {header_loc:<35} | {header_yr:<15}")
    print("-" * 100)
    for yr_num, comp, loc, yr_str in records:
        print(f"{comp:<45} | {loc:<35} | {yr_str:<15}")

except (BrokenPipeError, IOError):
    pass
except Exception as e:
    print(f"Error parsing CSV: {e}", file=sys.stderr)
    sys.exit(1)
'

