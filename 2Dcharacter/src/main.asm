org 0x7e00

mov ah,0x00 	; funciton to establish video mode
mov al,0x13 	; VGA mode, 320x200 pixels, 256 colors
int 0x10 	; video functions    

jmp main

; modules
%include "src/graphics.asm"
%include "src/character.asm"

main:

mov byte[Graphics.background_color],15 ; white
call Graphics.paint_background

mov word[Character.speed],5 
mov byte[Character.color],4 ;red
mov word[Character.y],10
mov word[Character.x],10
mov word[Character.width],30
mov word[Character.height],30

call Character.paint
call KeyHandler.start

jmp $
times 4096-($-$$) db 0
