$processname=Read-Host "Name the process"
$memthreshold=80MB

do{

    $process=Get-Process $processname
    if($process){
        $mem=$process.WorkingSet

        Write-Host "$processname is using $($mem/1MB)MB of memory"

        Start-Sleep 3
    }}while($process -and $mem -lt $memthreshold)

#after the loop ends find out why it ended. 
if($process){
    Write-Host "$process"
    write-host "Exited the loop bc the process exceeded threshold"
}
