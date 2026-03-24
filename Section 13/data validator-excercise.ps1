
[string]$input=Read-Host "enter a date in this forma mm-dd-yyyy"
#$input.GetType()

if($input -notmatch "\d\d\-\d\d\-\d\d\d\d"){
    Write-Host 'enter this in date format'
}else{
    Write-Host 'valid'
}