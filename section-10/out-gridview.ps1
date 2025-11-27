Get-Service | sort-Object -Property status | Out-GridView


Get-Service | sort-Object -Property status | Out-GridView



# Create an HTML report of the twenty most memory hungry applications  
Get-Process | Sort-Object -Descending WS | Select-Object -First 20 | Tee-Object out-gridview | ConvertTo-Html | Out-File get-proc.html