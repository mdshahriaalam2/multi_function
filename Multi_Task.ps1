#Start
write-host("Multi Functional script...!`n")

#menu Function
function get-menu{
write-host("Choose what you want to do: `nTo play a game, press 1`nTo study, press 2`nTo listen to music, press 3`nTo end powershell session, press 4`n")

$validChoices = '1', '2', '3', '4'

do{
$choice = read-host("Enter (1-4) ")
if ($choice -notin $validChoices) {
Write-Host "Error: '$choice' is out of range." -ForegroundColor Red
}
} while ($choice -notin $validChoices)
[int]$choice
}

#Start Game function
function start_game{
start-process -filepath "https://playhop.com/app/race-survival-arena-king-288720"
}

#start Open VMA function
function open_VMA{
start-process -filepath "https://vma2023.viko.lt/login/index.php"
}

#Play song function
function play_song{
mediaplayer "C:\Users\s067847\Downloads\music.mp3" }


#main function
function main{
$choice = get-menu
switch($choice){
"1"{
start_game
main
}"2"{
open_VMA
main
}"3"{
play_song
main
}"4"{
write-host ("Have a nice day")
exit 0

}
default{"  "}}
}

#Call Main Function
main




