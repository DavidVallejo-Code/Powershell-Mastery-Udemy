$Categorymap=@{
    ".txt"="documents"
    ".doc"="documents"
    ".jpg"="images"
    ".png"="images"
    ".html"="web"


}

Write-Host $Categorymap[".txt"]


function move-filetocategory($file,$category){
    #Write-Host "moved: $($file.Name) ->$category"
    $destinationfolder="$pwd\$category"

    if(!(Test-Path $destinationfolder)){
        [void](New-Item -ItemType Directory -Path $destinationfolder -WhatIf)

     }

     $destinationpath="$destinationfolder\$($file.name)"

     Move-Item $file.fullname $destinationpath -WhatIf
     Write-Host "$file.fullname has been moved to $destinationfolder"

}

$categorycount=0
foreach($file in Get-ChildItem -File){
    $extension=$file.Extension.ToLower()
    
    #If we are filtering for this type of extension category send it to function.  
    if($Categorymap.ContainsKey($extension)){
        #Since we are using the document types and not the extensions to create folders we want to send document type 2 function 
       Write-Host "$extension -> $($Categorymap[$extension])"
        move-filetocategory $file $Categorymap[$extension]
    }
}