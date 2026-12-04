#!/usr/bin/env python3
import json
import sys

with open("report.json") as f:
    data = json.load(f)
found = 0

for result in data.get("Results", []):
    for secret in result.get("Secrets", []):
        print(f"ERROR! Secret found: {secret.get('Title')}")
        found+=1

if found > 0:
    sys.exit(1)
else:
    print("OK! No threats found.")
    sys.exit(0)






