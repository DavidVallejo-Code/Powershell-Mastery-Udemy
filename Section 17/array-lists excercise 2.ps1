

$ProcessCategories = @{
    Browsers = @('chrome','msedge','firefox')
    System   = @('svchost','wininit','lsass')
    Shell    = @('explorer','powershell')
    Other    = @()   # default / catch-all
}

$processfound=@()
$categorycount=@{}
$proclist=@{} #hashtables that will save the names found
$procgenlist=[System.Collections.Generic.List[object]]::new()

$proc=Get-Process

function findhashtable-category {
    param([string]$lookup, [hashtable]$table)


    # save the hashtable keys in $cat
    foreach($cat in $table.GetEnumerator()){
        #Pre-initialize. going to count all the times this category shows up
        $categorycount[$cat]=0
        #save teh process' found. key is the the same keys as $processcategories. but value would be processes found
        $proclist[$cat]=[System.Collections.Generic.List[object]]::new()
        $currentcat=$cat.key
        #loop through hashtable keys
        foreach($p in $cat.value){
            #if($lookup -eq $p){ return "$p found in $currentcat"}
            write-host "$p being added to list"
            $procgenlist.Add($p)
        }

    }
    write-host 
    
    $procgenlist
}




findhashtable-category "chrome" $ProcessCategories
