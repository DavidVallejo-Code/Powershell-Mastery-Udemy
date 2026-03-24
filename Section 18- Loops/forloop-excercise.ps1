

Get-Service -Name GamingServices


for($i=1; $i -le 5; $i++){
    

    if($($(Get-Service -Name GameInputRedistService).Status) -eq 'Stopped'){
        Write-Host "waiting $i seconds"
        sleep -Seconds $i
        Stop-Service GamingServices
        break}
}

