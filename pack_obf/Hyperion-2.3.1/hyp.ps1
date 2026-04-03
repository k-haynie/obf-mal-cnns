$files = Get-ChildItem -LiteralPath C:\Users\astro\Desktop\Shared\code\thesis\data\PE\Virus\ -File

$i = 0

foreach ($f in $files) {
    $i++
    echo $i $f

    if (Test-Path -Path "C:\Users\astro\Desktop\Shared\code\thesis\data\PE\Obf_Virus\$f") {
    } else {
        echo "$f"
        ./hyperion.exe  C:\Users\astro\Desktop\Shared\code\thesis\data\PE\Virus\$f C:\Users\astro\Desktop\Shared\code\thesis\data\PE\Obf_Virus\hyp_$f
    }
}


# for ($i = 1; $i -le 1600; $i++) {
#     $f = $files | Get-Random
#     echo $f

#     if (Test-Path -Path "C:\Users\astro\Desktop\Shared\code\thesis\data\PE\Obf_Benign\hyp_$f") {
#     } else {
#         echo "Iteration $i  - $f"
#         ./hyperion.exe  C:\Users\astro\Desktop\Shared\code\thesis\data\PE\Obf_Benign\$f C:\Users\astro\Desktop\Shared\code\thesis\data\PE\Obf_Benign\blend_hyp_upx_$f
#     }
# }