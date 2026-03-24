$compname=$env:COMPUTERNAME
[int]$freespace=(Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DeviceID -EQ "$($drive):").FreeSpace/1Gb
[int]$totalsize=(Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DeviceID -EQ "$($drive):").Size/1Gb


$report="system health report`n"
$report+="---------------`n"
$report+="generated on 
