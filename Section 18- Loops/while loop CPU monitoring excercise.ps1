& '.\basic while loop.ps1'


#cpu=(Get-CimInstance Win32_Processor).LoadPercentage

while($true){
    $cpu=(Get-CimInstance Win32_Processor).LoadPercentage
    sleeper 3
    
    if($cpu -gt 15){
        $date=Get-Date -Format "MM/dd/yyyy HH:mm "
        Write-Host
        $msg="cpu is running higher than 15, reading at $cpu" 
        Add-Content "C:\Users\uprig\OneDrive\Desktop\GIT-Code\Powershell-Mastery\Section 18- Loops\cpulogs.txt" -value "$msg--$date"

        write-host "running at $CPU" -ForegroundColor Red
    }else{
        Write-Host "The CPU is running under the threshold $cpu" -ForegroundColor green
    }
}
