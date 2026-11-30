# Shift qrcode (44) down to qrcode (1) into 45.png down to 2.png
44..1 | ForEach-Object {
    if (Test-Path "qrcode ($_).png") {
        $newNum = $_ + 1
        Rename-Item -Path "qrcode ($_).png" -NewName "$newNum.png"
    }
}

# Rename qrcode(0).png to 1.png
if (Test-Path "qrcode(0).png") {
    Rename-Item -Path "qrcode(0).png" -NewName "1.png"
}
