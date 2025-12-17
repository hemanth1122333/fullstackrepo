
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 1000H

Mov SI, 4000H
Mov cx, 5 
; add your code here
Mov BX, 0
Mov AX, 0
L1:
   Mov AL, [SI+1]
   SHR AL, 1
   JC NEGATIVE
   
   INC BX
   JMP CONTINUE
   
NEGATIVE:
INC DX

CONTINUE:
    INC SI
    LOOP L1
    
    
HLT
END




