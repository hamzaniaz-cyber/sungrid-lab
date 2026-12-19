# Run in an ADMIN PowerShell on the Windows host.
Get-NetAdapter | Where-Object { $_.InterfaceDescription -like "*Host-Only*" } | Format-Table Name, InterfaceDescription
# Use the Name shown above:
New-NetFirewallRule -DisplayName "Block lab to host" -Direction Inbound `
  -InterfaceAlias "VirtualBox Host-Only Network" -Action Block
Get-NetFirewallRule -DisplayName "Block lab to host" | Format-List DisplayName, Direction, Action, Enabled
