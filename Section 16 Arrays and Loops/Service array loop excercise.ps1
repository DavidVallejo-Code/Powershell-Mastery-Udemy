
$extensions=@("txt","ps1","jpg","jpeg","pdf")
$totafiles=0

foreach($i in $extensions){
    
    $player=(Get-ChildItem -File "*$i")
    Write-Host "There are $($player.count) $i files: "
    Write-host " ----- $($player.BaseName)"
    #$player.count
    $totafiles+=1

}

Write-Host "total files found:$totafiles"