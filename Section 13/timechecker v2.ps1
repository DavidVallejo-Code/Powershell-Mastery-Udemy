$currentday=(Get-Date).DayOfWeek
$currenthour=(get-date).Hour
#check weekday
#type coercion 0=sunday, 1=monday, etc
$isweekday=$currentday -ge 1 -and $currentday -le 5

$businesshours =$currenthour -ge 9 -and $currenthour -lt 17

Write-Host "$isweekday and $businesshours"

if($isweekday -and $businesshours){
    Write-Output 'business hours'
}
elseif(-not $isweekday -or -not $businesshours){
    Write-Host 'We are Off hours'
}elseif($currentday -like "wednesday" -and $currenthour -ge 14 -and $currenthour -lt 15){
    Write-Host 'team meeting time'
}