$counter=1
pwd

function sleeper{
    param([int]$seconds)

    Start-Sleep $seconds
    #Write-Host "writing to $seconds seconds"
   # while($counter -le $seconds){
    #    sleep -Seconds 1
     #   write-host "this is iteration $counter"
      #  $counter++
    #}

}



function guessinggame{
    Write-Host 'to exsi thte game type STOP'
    $answ=Read-Host "What is your guess"
    while($answ -ne "STOP"){
        Write-Host 'enter something'
        $answ= Read-Host "what is your guess"
    }
}

function folderpath{
    
    param([string]$folderpath,$seconds)
    #sleeper $seconds
    $filecount=(Get-ChildItem $folderpath).count
    Write-Host "Monitoring path $folderpath. There is now $filecount files"

    while($true){
        Start-Sleep $seconds
        $newcount=(Get-ChildItem $folderpath).count

        if ($newcount -ne $filecount){
            Write-Host "There is a filechange detected. There is now $newcount files. There used to be $filecount"
            $filecount=$newcount
    }
    }
}

#folderpath "Downloads" 3