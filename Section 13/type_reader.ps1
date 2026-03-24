$input=Read-Host "Type in a number to guess"
$rightanswer=[int]2


function yourguess{
    param([int]$yourguess)

    if($yourguess -eq $rightanswer){
        Write-Host 'you win'
        break
    }

    elseif($yourguess -gt $rightanswer){
        Write-Host 'your guess is too high'
        $newinput=Read-Host "Type in a number to guess"
        yourguess $newinput
    }

    else{
        Write-Host 'your guess is too low'
        $newinput=Read-Host "Type in a number to guess"
        yourguess $newinput
    }
}


if($input -as [int]){
    yourguess $input
}else{
    Write-Host "your input of $input is not a valid number, try again"
}
