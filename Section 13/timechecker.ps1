$times=Get-Date


function bool-weekday{
    param([string]$day)

    if(($day -like "Sunday")-or ($day -like "Saturday")){
        return $false
    }else{
        return $true 
    }
}

if(bool-weekday){
    
}elseif(($day -like "Sunday")-or ($day -like "Saturday")){
    if($times.Hour -lt 9 -or $times.Hour -gt 17){
        
    }

$day=Read-Host "enter the day" 
bool-weekday $day
