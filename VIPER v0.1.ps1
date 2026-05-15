Write-Host ""
Write-Host ""
Write-Host ""
Write-Host "Welcome to " -NoNewLine 
Write-Host "V.I.P.E.R (Voice Inventory & Port Editor Reporter) " -ForegroundColor Green -NoNewLine 
Write-Host "v0.1"
Write-Host "The only functionality currently is pinging multiple devices"
Write-Host ""

$targets = Read-Host "Enter devices to ping (separated by a space)"
 
# Split the input into a list
$targetList = $targets -split " " | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
 
Write-Host ""

# Does a loop to ping each target to success or fail
foreach ($target in $targetList) {
    Write-Host "Pinging $target..." -ForegroundColor Cyan
    if (Test-Connection -ComputerName $target -Count 4 -Quiet) {
        Write-Host "Success! $target is reachable :)" -ForegroundColor Green
    }
    else {
        Write-Host "Failed! Could not reach $target :(" -ForegroundColor Red
    }
    Write-Host ""
}

Read-Host "Press Enter to exit"
