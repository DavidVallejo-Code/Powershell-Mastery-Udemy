$counter=1

#while($counter -le 5){
 #   sleep -Seconds 1
  #  write-host "this is iteration $counter"
   # $counter++
#}

$folderpath='C:\Users\uprig\OneDrive\Desktop'
$filecount=(Get-ChildItem $folderpath).count



while($true){
    
    sleep -Seconds 5
    $newcount=(Get-ChildItem).count
  if($filecount -lt $newcount){
        Write-Host "new file detected, old count used to be $filecount, and new count is $newcount"
        Write-Host "Setting file as part of new file count"
        $filecount=$newcount
    }
}