

function check-process{

    param([string]$processname)
    $process=Get-Process -Name $proc


    if($process){
        Write-Host "$processname is already running"
    }else{
        Write-Host "$processname is not running. attempting now"

        Start-Process $processname

        Start-Sleep -Seconds 2

        if(Get-Process -Name $processname){
            Write-Host "$processname has been started"
         }else{
            Write-Host "failed to start the process $processname"
            }
    
}}