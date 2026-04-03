#!/bin/bash
files=`ls -Sr /home/kaelynh/Desktop/code/thesis/data/APK/Benign/ | head -n 300`
for file in $files; do
        name=${file##*/}
        name2=${name%%\.apk}
        echo $name
        python3 -m obfuscapk.cli \
            -o CallIndirection \
            -o MethodOverload \
            -o Rebuild\
            -w /home/kaelynh/Desktop/code/thesis/obfuscapk \
            -d /home/kaelynh/Desktop/code/thesis/data/APK/Obf_Benign/p3_$name \
            -p /home/kaelynh/Desktop/code/thesis/data/APK/Benign/$file
        rm -r /home/kaelynh/Desktop/code/thesis/obfuscapk/$name2    

done


# missed 001248a66e178bebdfbdca691b841832d4b2c04ef295a17fbe9b35f726d10a21.apk
# 001248a66e178bebdfbdca691b841832d4b2c04ef295a17fbe9b35f726d10a21.apk
#00c3aae6b765da3ea08b4cd61edeb76ed9824573b7f65a1aaba6b69db422ac7f.apk


# pass 1 with
            # -o ConstStringEncryption \
            # -o ArithmeticBranch \
            # -o Rebuild \

# pass 2 with 
            # -o Nop \
            # -o Goto \
            # -o Rebuild \

# pass 3 with 
            # -o CallIndirection \
            # -o MethodOverload \
            # -o Rebuild \