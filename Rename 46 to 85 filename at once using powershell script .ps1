45..84 | ForEach-Object {
    $oldName = "qrcode ($($_)).png"
    $newName = "$($_ + 1).png"
    
    if (Test-Path $oldName) {
        Rename-Item -Path $oldName -NewName $newName
    }
}
