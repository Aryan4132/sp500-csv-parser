# S&P 500 Companies CSV Parser

Bash shell script to download S&P 500 constituents CSV and output Company Name, Location, and Founding Year sorted chronologically by founding year.

## Features
- Fetches live CSV data from GitHub datasets repository.
- Parses quoted CSV fields (e.g. `"City, State"`).
- Extracts founding years and sorts records numerically.
- Formatted tabular output.

## Usage

```bash
bash parse_sp500.sh
```

## Example Output

```text
COMPANY NAME                                  | LOCATION                            | FOUNDING YEAR  
----------------------------------------------------------------------------------------------------
BNY Mellon                                    | New York City, New York             | 1784           
State Street Corporation                      | Boston, Massachusetts               | 1792           
JPMorgan Chase                                | New York City, New York             | 2000 (1799 / 1871)
```
