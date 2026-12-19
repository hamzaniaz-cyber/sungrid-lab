# Short note: what I did and why

I built a two-machine lab in VirtualBox: `lab-ubuntu` (192.168.56.10) and `field-server`
(192.168.56.20), both Ubuntu Server on a host-only network (192.168.56.0/24). I removed the
NAT adapter after installation, set static IPs with no default gateway, and added a Windows
Firewall rule so the field server cannot reach my host. I took a snapshot called `clean-lab`
on both machines before testing.

I did this so the later backup and ransomware exercises cannot affect any real network.
The ping, `ip route` and curl output in `evidence/` shows the VMs reach each other but not
the internet, and that the field server cannot reach the host.
