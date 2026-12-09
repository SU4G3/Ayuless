#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Compare complete unsigned APKs and explain differing ZIP entries."""
import argparse
import hashlib
import json
from pathlib import Path
from zipfile import ZipFile


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def inventory(path):
    with ZipFile(path) as archive:
        names = archive.namelist()
        if len(names) != len(set(names)):
            raise ValueError(f'Duplicate ZIP entries in {path}')
        return {name: hashlib.sha256(archive.read(name)).hexdigest() for name in names}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('first', type=Path)
    parser.add_argument('second', type=Path)
    parser.add_argument('--report', type=Path, required=True)
    parser.add_argument('--abi', choices=['armeabi-v7a', 'arm64-v8a', 'x86', 'x86_64'])
    args = parser.parse_args()
    first, second = inventory(args.first), inventory(args.second)
    report = {
        'first_sha256': digest(args.first),
        'second_sha256': digest(args.second),
        'only_first': sorted(first.keys() - second.keys()),
        'only_second': sorted(second.keys() - first.keys()),
        'changed_entries': sorted(k for k in first.keys() & second.keys() if first[k] != second[k]),
    }
    report['identical'] = report['first_sha256'] == report['second_sha256']
    report['native_abis'] = {
        label: sorted({name.split('/')[1] for name in entries
                       if name.startswith('lib/') and name.endswith('.so')})
        for label, entries in [('first', first), ('second', second)]
    }
    report['abi_matches'] = args.abi is None or all(
        abis == [args.abi] for abis in report['native_abis'].values()
    )
    args.report.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))
    raise SystemExit(0 if report['identical'] and report['abi_matches'] else 1)


if __name__ == '__main__':
    main()
