$anyunresponsive=$false

foreach($i in Get-Process){

    if(!$i.responding){
        Write-Host "$($i.name) is NOT responding"
        $anyunresponsive=$true
    }else{
        Write-Host "$($i.Name) is all good"
    }
}