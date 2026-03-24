param([string]$dir="C:\Users\uprig\OneDrive\Desktop",[string[]]$extensions=@("txt"))
    Write-Host "Printing directory $dir `n`n" -BackgroundColor Green -ForegroundColor Black

$services=@(
    @("wuauserv",'windows update'),
    @('windefend','Windows Defender')
    )

foreach($i in $extensions){

    $player=(Get-ChildItem $dir -File "*$i")
    Write-Host "There are $($player.count) $i files: "
    Write-host " ----- $($player.BaseName)"
    #$player.count
    $totafiles+=1

}

Write-Host "total files found:$totafiles"




# Update element of 2d arra
