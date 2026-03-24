# Bring in the functions of passwords.ps1 to use in this script. 
. "C:\Users\uprig\OneDrive\Desktop\GIT-Code\Powershell-Mastery\Section 14\passwords.ps1"

Write-Host 'this is the file renamer app'


    function sign-in {
        param([string]$username,[string]$password)
        $attempt= try-password $username $password

        if ($attempt){
            return $true
        }else{
            return $false
        }

    }

    
    function file-namer {
        param([string]$newname,[string]$user)
        Write-Host $user
        $fileexists=test-path "C:\Users\uprig\OneDrive\Desktop\GIT-Code\Powershell-Mastery\Section 14\$newname"
        Write-Host $newname
 

        if($fileexists){
            $newdate=Get-Item $newname
            Add-Content .\UserreadLogs.txt "User $user has read the contents of $newname on $(Get-Date)"
            
           

        }else{
            Write-Host 'this file does not exist'
        }
        }

function file-reader{
    param([string]$filetoread,[string]$user, [string]$password)
    Write-Host "testing path $(Test-Path $filetoread)"
    $fileexists=test-path $filetoread
    $signin=sign-in $user $password

    if($fileexists -and $signin){
        Get-Content $filetoread
        file-namer $filetoread $user

    }elseif(-not $fileexists){
        Write-Host $fileexists
        write-host 'that file does not exist'
    }elseif(-not $signin){
        Write-Host 'bad sign in'
    }

}
admi
$filename=Read-Host 'enter the name of the file'
    #true or false. 
    #$fileexists=Test-Path $filename
$user=Read-Host 'enter username'
$password=Read-Host 'enter password'

file-reader $filename $user $password
