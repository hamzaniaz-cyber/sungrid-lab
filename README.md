# SunGrid Solar: Isolated Linux Lab (Task 1)

A sealed lab I own, used later for backup, restore and ransomware-recovery testing.
Only my own lab machines were tested. No other system was scanned or touched.

## Lab machines

| Name         | Role                   | OS                  | IP             | Network                 |
|--------------|------------------------|---------------------|----------------|-------------------------|
| lab-ubuntu   | Analyst / lab VM       | Ubuntu Server 24.04 | 192.168.56.10  | VirtualBox host-only    |
| field-server | Simulated field server | Ubuntu Server 24.04 | 192.168.56.20  | VirtualBox host-only    |

Shared network: VirtualBox Host-Only `192.168.56.0/24`, DHCP disabled.
Host (Windows 10) adapter on that network: `192.168.56.1`.

## Network diagram

```
 [lab-ubuntu 192.168.56.10] ---- host-only 192.168.56.0/24 ---- [field-server 192.168.56.20]
                                          |
                      host 192.168.56.1 (inbound BLOCKED by firewall rule)
                                          X
                                  no route to internet
```

## How isolation is enforced
1. Each VM has a single network adapter, set to Host-only. The temporary NAT adapter
   used only to install packages was removed before the snapshot.
2. Static IPs via netplan with no default gateway, so there is no route off the subnet.
3. A Windows Firewall inbound block rule on the host-only adapter stops the
   field server reaching the host (`scripts/host-firewall.ps1`).

## Snapshot
Name: `clean-lab`, taken on both VMs on DATE_HERE, after setup and before any testing
(`scripts/take-snapshots.ps1`).

## Evidence
- `evidence/evidence-lab-ubuntu.txt`
- `evidence/evidence-field-server.txt`
- `evidence/host-side.txt`
- `evidence/commands.txt` lists every command used.

Summary (fill from the real files):

| Check                              | Expected                         | Result |
|------------------------------------|----------------------------------|--------|
| lab-ubuntu <-> field-server ping   | succeeds                         |        |
| ping 8.8.8.8 from each VM          | Network is unreachable           |        |
| ping google.com from each VM       | name resolution fails            |        |
| curl https://example.com           | fails                            |        |
| field-server -> host 192.168.56.1  | 100% packet loss                 |        |
| `ip route` on each VM              | only 192.168.56.0/24, no default |        |

## Reproduce
Follow `evidence/commands.txt` in order.
