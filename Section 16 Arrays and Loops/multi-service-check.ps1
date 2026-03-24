

$services=@(
    @("wuauserv",'windows update'),
    @('windefend','Windows Defender')
    )

function status-checker{
    param([string]$checker)
    #Write-Host $checker

    if(check-status $checker){
        Write-Host 'it is running'{
    
    }else{
        Write-Host '$checker is not running'
    }
    }
}

function check-status{
    param([string]$serv)
    $servstat=(Get-Service -Name $serv).Status

    if($servstat -eq "Running"){
        #return $true
        Write-Host "$serv is running"
    }else{
        #return $false
        Write-Host "$serv is not running"
    }
}

foreach ($service in $services){
    #Write-Host "Service ame is $($service[0]) `n and display name is $($service[1]) `n`n"

    status-checker $service[0]
}






