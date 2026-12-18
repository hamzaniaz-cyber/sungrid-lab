# Commands used

## Static IP (netplan) - lab-vm (use 192.168.56.20/24 on field-server)
File: /etc/netplan/50-cloud-init.yaml
```yaml
network:
  version: 2
  ethernets:
    enp0s3:
      addresses: [192.168.56.10/24]
```
```bash
sudo netplan apply
```

## Checks run on each machine
```bash
hostname
ip a
ip route
ping -c 3 <other-machine-ip>      # should work
ping -c 3 8.8.8.8                 # should fail
curl -m 5 -I https://example.com  # should fail
curl -m 5 -I http://192.168.56.20 # should work (nginx on field-server)
```

## Host unreachable test (run on field-server)
```bash
ping -c 3 <host Wi-Fi/LAN IP from ipconfig>
ping -c 3 192.168.56.1
```
Windows firewall rule used if the host adapter still answered (PowerShell as Administrator):
```powershell
New-NetFirewallRule -DisplayName "Block lab to host" -Direction Inbound -RemoteAddress 192.168.56.0/24 -Action Block
```
