
function check-servicestatus{
    param([string]$service)
    $s=Get-Service $service

    if($s.Status -eq 'Stopped'){
    Write-Host "the service $($s.Name) is not running"
    }else{
        Write-Host " the service is already running"
    }
}


$serv=Read-Host "What service would you like to check"
check-servicestatus $serv