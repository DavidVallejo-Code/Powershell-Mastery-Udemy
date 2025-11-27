# this will add a log of the log file every time it is run

$MonthDir=Get-Date -Format MMMM


if(Test-Path "$MonthDir"){
    write-host "Directory $Monthdir already exists"
    }else{
        New-Item -ItemType Directory -Name $MonthDir
        New-Item -ItemType File -Name "Logs.txt" -Path $MonthDir
    }
#New-Item -ItemType File -Name 

Add-Content  -Path ".\$MonthDir\Logs.txt" -Value "New view on $(Get-Date)"