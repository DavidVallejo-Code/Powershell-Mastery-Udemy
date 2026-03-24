

Get-Service -Name GamingServices
$servicestarted=$false

for($i=1; $i -le 5; $i++){
    
    $service=Get-Service -Name GamingServices
    if($service.Status -eq 'Running'){
        Write-Host "$service is already running" -ForegroundColor Green
        $servicestarted=$true
        break
    }

    Write-Host "attempting to start gaming service"
    Start-Service -Name GamingServices
}

