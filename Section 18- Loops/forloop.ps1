#syntax 
for($i; <condition>;<repeat>){
    <command block>
}

for($i=1; $i -le 20; Write-Host 'killa'){
    Write-Host $i 
    $i++
}


$server='google.com'
$successulping=$false
$max=5

for($attempt=1; $attempt -le $max;$attempt++){
    $timeout=$attempt*1000
    Write-Host "attempt $attempt with timeout $timeout ms"

    $result=Test-Connection -ComputerName $server -count 1 -timeout $timeout

    if($result){
        $successulping=$true
        Write-Host 'success'
    }else{
        Write-Host 'failed'
    }
}