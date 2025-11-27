 # Format list

 Get-Process -Name Obsidian| Format-List *


 # 
Get-Process | Sort-Object -Descending CPU | SELECT-OBJECT -First 5 | Format-Table ID,NAME,CPU,threads


Get-Process | Format-Wide



# excercise
Get-Service | sort-Object -Property status | Select-Object -First 10 | Format-Table Name,Status,Starttype -AutoSize


# 