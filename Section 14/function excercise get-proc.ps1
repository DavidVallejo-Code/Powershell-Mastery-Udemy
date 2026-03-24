function check-processStatus{
    param([string]$process)
    
    try{
        $proc=Get-Process -Name $process -ErrorAction Stop
        if($proc.status -like "running"){
            Write-Host "process $process is already running"
        }else{
            Write-Host "process $process is not running, starting now"
            Start-Process $process
        }
    }catch{
        Write-Host "Process $proess was not found"
    }

}