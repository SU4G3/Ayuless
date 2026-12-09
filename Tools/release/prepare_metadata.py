#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Write checksums and exact upstream provenance for an already signed APK."""
import argparse
import hashlib
from pathlib import Path
import subprocess

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('apk', type=Path)
parser.add_argument('--upstream', required=True, help='Exact Telegram commit used by this build')
parser.add_argument('--output', type=Path, required=True)
args = parser.parse_args()
commit = subprocess.check_output(['git', 'rev-parse', '--verify', args.upstream + '^{commit}'], text=True).strip()
properties = subprocess.check_output(['git', 'show', commit + ':gradle.properties'], text=True)
version = next(line.split('=', 1)[1] for line in properties.splitlines() if line.startswith('APP_VERSION_NAME='))
with args.apk.open('rb') as apk:
    digest = hashlib.file_digest(apk, 'sha256').hexdigest()
args.output.mkdir(parents=True, exist_ok=True)
(args.output / 'SHA256SUMS.txt').write_text(f'{digest}  {args.apk.name}\n')
(args.output / 'UPSTREAM.md').write_text(f'Telegram Android {version}\n\nSource: https://github.com/TelegramMessenger/Telegram-Android/commit/{commit}\n')
print(f'Prepared metadata for {args.apk.name}; Telegram {version}, {commit}')
