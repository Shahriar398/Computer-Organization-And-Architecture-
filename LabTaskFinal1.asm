.MODEL SMALL 
.STACK 100h
.DATA
.CODE
MAIN PROC
    XOR ax,ax
    mov bx,8831h
    mov cx,16
    top:
    rol bx,1
    jnc next
    
    inc ax
    
    next:
    loop top
    
    end:
    ;mov ah,2
    ;add a1,30h
    ;mov d1,a1
    ;int 21h
    
    mov ah,4ch
    int 21h
   main endp
   end main 