# Short note: what I did and why

I built two Ubuntu Server VMs in VirtualBox, `lab-vm` and `field-server`, on a host-only
network (192.168.56.0/24) with no NAT, no bridge and no default gateway. I did this so I can
safely test backup and ransomware recovery later without touching any real system.

I proved the isolation with `ip route`, ping and curl on both machines, plus a test that the
field server cannot reach my host, and saved all output as text in `evidence/`. I took a
snapshot called `clean-lab` as a restore point before making any other changes.
