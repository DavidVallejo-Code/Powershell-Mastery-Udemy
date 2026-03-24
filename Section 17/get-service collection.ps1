$running=0
$stopped=0
foreach($i in Get-Service){

    Write-Host "$($i.name) is status: $($i.Status)"
    
    if($i.status -eq "RUNNING"){
        Write-Host "service is running"
        $running+=1
    }elseif($i.status -eq "STOPPED"){
        Write-Host "service is not running"
        $stopped+=1
    }
}

Write-Host "total stopped = $stopped"
Write-Host "total running = $running"