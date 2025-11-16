

# Pipe the output to sort object so that you show by descending order so you can see biggest 3 memory hogs
Get-Process | Sort-Object -Descending -Property WS | Select-Object -First 3