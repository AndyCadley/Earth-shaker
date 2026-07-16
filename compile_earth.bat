@ECHO OFF

del recompile\earthshaker.cpr
del earth.labels

set ASM=c:\rasm\rasm_w64.exe
set BASE=.

cls

%ASM% earth_shaker_cpc.asm -sw -o recompile\earthshaker

