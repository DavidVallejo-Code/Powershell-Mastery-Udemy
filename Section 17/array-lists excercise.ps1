param([string]$getmem,[string]$search,[switch]$showproc)

$bigmem=[System.Collections.ArrayList]::new()


function readoutmem{
    param([object[]]$arry)
    Write-Host $bigmem

    foreach($a in $arry){
        Write-Host "$a.name has $([math]::Round($a.WorkingSet/1MB,2)) MB of mem"
    }
    
}

function searcharray{
    param([string]$key, [object[]]$arry)

    foreach($i in $arry){
        if($i.Name -eq $key){
            Write-Host "$key is a high intense mem program"
        }

    }

}



$highmem=Get-Process | Sort-Object workingset -Descending

#$i is not an array, It is one ServiceController object
foreach($i in $highmem){

    #Write-Host "$($i.name) is status: $($i.Status)"
     
    if($i.workingset -gt 100MB){
       # Write-Host "service is running"
        $bigmem.Add($i) | Out-Null
}
}
if($showproc){
    Write-Host "========SHOWING HIGH MEM PROC======"
    readoutmem $bigmem
}

if($search){
    searcharray $search $highmem

}

Write-Host "total high mem = $($highmem.count)"
