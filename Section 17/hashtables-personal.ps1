$namedb=@{
    "juan"="no good"
    "david"="good"
    "pedro"="maybe"
    "jose"="no good"
    "maria"="maybe"


}



function analyzename {
    param([string]$name)
    $analysis=$namedb[$name]

    Write-Host "hello $name ... hold why we process" 


        switch($analysis){
        "good"{Write-Host "good to go"}
        "no good"{Write-Host "arrest"}
        "maybe"{Write-Host "pending....arrest"}
    
        }
}




$name=Read-Host "I am the Ges, type your name"
analyzename $name