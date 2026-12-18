#!/usr/bin/env python3
"""Runs isolation checks on a lab machine and saves the output as text.
Usage: python3 check_isolation.py <peer-ip> [host-ip]
Only tests my own lab machines.
"""
import subprocess
import socket
import sys
from datetime import datetime

peer = sys.argv[1] if len(sys.argv) > 1 else "192.168.56.20"
host_ip = sys.argv[2] if len(sys.argv) > 2 else "192.168.56.1"

checks = [
    ("Hostname", ["hostname"]),
    ("IP addresses", ["ip", "a"]),
    ("Routing table (expect no 'default via')", ["ip", "route"]),
    (f"Ping peer {peer} (should WORK)", ["ping", "-c", "3", "-W", "2", peer]),
    ("Ping internet 8.8.8.8 (should FAIL)", ["ping", "-c", "3", "-W", "2", "8.8.8.8"]),
    ("Curl internet (should FAIL)", ["curl", "-m", "5", "-I", "https://example.com"]),
    (f"Curl peer http://{peer} (should WORK if web server runs)", ["curl", "-m", "5", "-I", f"http://{peer}"]),
    (f"Ping host adapter {host_ip}", ["ping", "-c", "3", "-W", "2", host_ip]),
]

outfile = f"evidence-{socket.gethostname()}.txt"

with open(outfile, "w") as f:
    f.write(f"Isolation check on {socket.gethostname()} at {datetime.now()}\n")
    for title, cmd in checks:
        f.write(f"\n===== {title} =====\n$ {' '.join(cmd)}\n")
        try:
            r = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
            f.write(r.stdout + r.stderr)
            f.write(f"[exit code: {r.returncode}]\n")
        except subprocess.TimeoutExpired:
            f.write("[timed out]\n")
        except FileNotFoundError:
            f.write("[command not found]\n")

print(f"Saved to {outfile}")
