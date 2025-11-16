#define variable 
$service='XblAuthManager'
$max=[int]5
$Servicestarted= $false

#loop through attemps



for($attempt=[int]1; $attempt -le $max; $attempt++){
    $services=Get-Service -Name $service
    if($services.Status -eq "Running"){
        Write-Host "service $service si already running" 
        $Servicestarted=$true
        break
    }

    ## Attemp start
    Start-Service -Name $service

    #wait 5 seconds and wait for status
    Start-Sleep -Seconds 5
    if($services.Status -eq 'Running'){
        Write-Host 'service $service is running now' 
    }else{
        Write-host '$service is still not running, attempting again' 
    }

    #add to next attempt
    if ($attempt -gt $max){
        
    }

}