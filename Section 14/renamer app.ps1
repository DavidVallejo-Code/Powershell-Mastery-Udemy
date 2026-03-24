    Write-Host 'this is the file renamer app'



    function file-namer {
        param([string]$newname)
        $fileexists=test-path $newname

 

        if($fileexists){
            $date=Get-Date -Format "mm-dd-YYYY"
            $newdate=Get-Item $newname
            [string]$sendnewdate=($newdate.BaseName + $(Get-date -Format "MM-dd-yyyy") + $newdate.extension)

        Write-Output $sendnewdate
        }else{
            Write-Host 'this file does not exist'
        }
        }

function file-reader{
    param([string]$filetoread,[string]$user)

    $fileexists=test-path $filetoread

    if($fileexists){
        $fileread=Get-Content $filetoread

    }else{
        write-host 'that file does not exist'
    }

}

$filename=Read-Host 'enter the name of the file'
    #true or false. 
    #$fileexists=Test-Path $filename
file-namer $filename


 