param([Parameter(Mandatory=$true)][string]$location)

$files=Get-ChildItem -File -Path $location
$filebreakdown=@()

foreach($file in $files){ 
    $fileinfo=@($file.BaseName,$file.Extension)
    #comma is needed, otherwise it would be flat array. , tells to treat as single unit. allowing for the 2d structure
    $filebreakdown+=,$fileinfo
    }


foreach($f in $filebreakdown){
    $filename=$f[0]
    $fileext=$f[1]
    
    Write-Host "File: $filename"
    Write-Host "File ext: $fileext `n`n"   
}
