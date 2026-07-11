@ECHO OFF

del recompile\earthshaker.cpr
del earth.labels

set ASM=c:\rasm\rasm_x64.exe
set BASE=.

cls

%ASM% earth_shaker_cpc.asm -s -o recompile\earthshaker

