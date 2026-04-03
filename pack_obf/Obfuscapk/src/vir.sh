#!/bin/bash
for file in /home/kaelynh/Desktop/code/thesis/data/APK/Virus/*.apk; do
    # if [ ! -e /home/kaelynh/Desktop/code/thesis/data/APK/Obf_Virus/${file##*/} ]
    # then
        name=${file##*/}
        name2=${name%%\.apk}
        dir=/home/kaelynh/Desktop/code/thesis/data/APK/Obf_Virus/p2.${file##*/}
        echo $name $dir
        python3 -m obfuscapk.cli \
            -o Nop \
            -o Goto \
            -o Rebuild \
            -w /home/kaelynh/Desktop/code/thesis/obfuscapk \
            -d $dir \
            -p \
            $file

        echo "/home/kaelynh/Desktop/code/thesis/data/APK/Obf_Virus/p2_${file##*/}"
        rm -r /home/kaelynh/Desktop/code/thesis/obfuscapk/$name2        
    # fi

done
