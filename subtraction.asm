.model small          ; memory model type
.stack 100h           ; stack size 256 bytes

.data                 
    num1 db 7        ; first number (7)
    num2 db 3         ; second number (3)

.code                 
start:                
    mov ax, @data     ; initialize data segment
    mov ds, ax        

    mov al, num1      ; load first number into AL
    sub al, num2      ; perform subtraction (AL = AL - num2)

    add al, '0'       ; convert result to ASCII character
    mov dl, al        ; move result to DL register
    mov ah, 02h       ; DOS print character function
    int 21h           ; interrupt to display the result

    mov ah, 4Ch       ; DOS terminate program
    int 21h           

end start             ; end of program


