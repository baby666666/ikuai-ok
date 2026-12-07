#!/usr/bin/env python3
"""Run role-store regression on a fresh SQLite fixture matching the 318 peer schema.
Pass --schema with /etc/defaults/config_db.conf from a legally available target
filesystem to test the exact original CREATE TABLE statements instead.
"""
import argparse
import pathlib
import re
import sqlite3
import subprocess
import tempfile

root = pathlib.Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--schema', type=pathlib.Path)
args = parser.parse_args()
fixture = """
CREATE TABLE wireguard(id INTEGER PRIMARY KEY, enabled TEXT DEFAULT 'no',
 name TEXT UNIQUE, interface TEXT DEFAULT 'auto', local_privatekey TEXT DEFAULT '',
 local_publickey TEXT DEFAULT '', local_address TEXT UNIQUE,
 local_listenport INTEGER DEFAULT 5000, peer_publickey TEXT DEFAULT '',
 presharedkey TEXT DEFAULT '', allowips TEXT DEFAULT '', endpoint TEXT DEFAULT '',
 endpoint_port INTEGER, mtu INTEGER DEFAULT 1420, keepalive INTEGER DEFAULT 10);
CREATE TABLE wireguard_peers(id INTEGER PRIMARY KEY, enabled TEXT DEFAULT 'no',
 comment TEXT DEFAULT '', interface TEXT DEFAULT '', peer_publickey TEXT DEFAULT '',
 presharedkey TEXT DEFAULT '', allowips TEXT DEFAULT '', endpoint TEXT DEFAULT '',
 endpoint_port INTEGER, keepalive INTEGER DEFAULT 10);
"""
with tempfile.TemporaryDirectory(prefix='nr318-role-store-') as tmp:
    path = pathlib.Path(tmp) / 'config.db'
    with sqlite3.connect(path) as db:
        if args.schema:
            original = args.schema.read_text(encoding='utf-8')
            for table in ('wireguard', 'wireguard_peers', 'wireguard_import'):
                match = re.search(r'CREATE TABLE\s+' + table + r'\s*\(.*?\n\);', original, re.S)
                assert match, table
                db.executescript(match.group())
            print('Using actual target table declarations', flush=True)
        else:
            db.executescript(fixture)
            print('Using native-schema compatibility fixture', flush=True)
        db.executescript((root / 'role_schema.sql').read_text())
        db.executescript((root / 'role_schema.sql').read_text())
    subprocess.run(['texlua', str(root / 'host-test/test_store.lua'), str(root), str(path)], check=True)
