param([switch]$showrunning,[switch]$showstopped)

$running=0
$stopped=0


$stoppedlist= [System.Collections.ArrayList]::new()
$runninglist= [System.Collections.ArrayList]::new()

function readout{
    param([string[]]$arry)

    foreach($a in $arry){
        Write-Host $a
    }
    
}

#$i is not an array, It is one ServiceController object
foreach($i in Get-Service){

    #Write-Host "$($i.name) is status: $($i.Status)"
     
    if($i.status -eq "RUNNING"){
       # Write-Host "service is running"
        $runninglist.Add($i.Name) | Out-Null
    }elseif($i.status -eq "STOPPED"){
      #  Write-Host "service is not running"
        $stoppedlist.Add($i.Name) | Out-Null
          
    }
}

if($showstopped){
    Write-Host "========SHOWING STOPPED SERVICES======"
    readout $stoppedlist
}
if($showrunning){
    Write-Host "========SHOWING RUNNING SERVICES======"
    readout $runninglist

}
Write-Host "total stopped = $($stoppedlist.count)"
Write-Host "total running =  $($runninglist.count)"