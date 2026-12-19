# Run on the Windows host AFTER both VMs are configured and sealed, BEFORE testing.
$vbm = "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe"
& $vbm snapshot "lab-ubuntu"   take "clean-lab"
& $vbm snapshot "field-server" take "clean-lab"
& $vbm snapshot "lab-ubuntu"   list
& $vbm snapshot "field-server" list
