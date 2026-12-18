# SunGrid Solar: Isolated Security Lab (Task 1)

## Purpose
A lab I own, used to safely test backup and ransomware recovery for SunGrid Solar's
sample field server. It is sealed off from the internet. All testing was done only
on my own lab machines. No other system was scanned or touched.

## Lab machines
| Machine | Role | OS | IP address | Network |
|---|---|---|---|---|
| lab-vm | Analyst machine | Ubuntu Server <version> | 192.168.56.10 | Host-only (vboxnet0) |
| field-server | Simulated SunGrid server | Ubuntu Server <version> | 192.168.56.20 | Host-only (vboxnet0) |

Shared network: VirtualBox Host-Only, 192.168.56.0/24, DHCP off.
No NAT, no bridged adapter, and no default gateway on either machine.

## Network diagram
```
 [ lab-vm 192.168.56.10 ] ---- host-only 192.168.56.0/24 ---- [ field-server 192.168.56.20 ]
                                         |
                               host adapter 192.168.56.1
                                         X  no route to the internet
```

## Setup steps
1. Installed VirtualBox <version> on a Windows 10 laptop.
2. Created `lab-vm` from the Ubuntu Server ISO. A temporary NAT adapter was used only to
   install `curl`, `net-tools`, `iputils-ping` and `nginx`.
3. Cloned it to `field-server` (full clone, new MAC addresses) and changed the hostname.
4. Removed the NAT adapter and attached only the host-only adapter to both VMs.
5. Set static IPs with netplan, with no gateway (see `notes.md`).
6. Took a snapshot named **clean-lab** on both VMs.
7. Ran the checks and saved the output in `evidence/`.

## Snapshot
Name: **clean-lab**, taken on both machines after sealing the network and before any other changes.

## Evidence (all saved as text)
| File | What it shows |
|---|---|
| evidence/lab-vm.txt | ip route, ping and curl from lab-vm |
| evidence/field-server.txt | ip route, ping and curl from field-server |
| evidence/host-unreachable.txt | field-server cannot reach the host (<describe the firewall rule used>) |

## Results
- `ip route` shows no `default via` line on either machine.
- Ping to 8.8.8.8 and curl to the internet fail on both machines.
- lab-vm and field-server can reach each other.
- field-server cannot reach the host (see evidence/host-unreachable.txt).

## How the evidence was made
Commands are listed in `commands.md`. `scripts/check_isolation.py` runs the same checks
and saves the output to a text file.
