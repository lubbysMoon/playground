;  sprite block
; --------------
; | ---------- |	  
; | |	     | |
; | | sprite | |
; | ---------- |
; --------------

Character:	

.name times 256 db 0
.speed dw 0
.color db 0
.x dw 0 
.y dw 0
.width dw 0
.height dw 0

.paint:
	mov bl,[.color]
	mov byte[Graphics.color],bl

	mov bx,[.y]
	mov word[Graphics.y],bx

	mov bx,[.x]
	mov word[Graphics.x],bx

	mov bx,[.width]
	mov word[Graphics.width],bx

	mov bx,[.height]
	mov word[Graphics.height],bx

	call Graphics.paint_rectangle

	ret
		
KeyHandler:

.start:
	mov ah,0x00
	int 0x16
	cmp al,"a"
	je .left
	cmp al,"w"
	je .up
	cmp al,"d"
	je .right
	cmp al,"s"
	je .down
	jmp .start

.update:
	call Graphics.paint_background
	call Character.paint
	jmp .start
		
.left:
	mov ax,[Character.speed]
	sub word[Character.x],ax
	jmp .update
.up:
	mov ax,[Character.speed]
	sub word[Character.y],ax
	jmp .update

.right:
	mov ax,[Character.speed]
	add word[Character.x],ax
	jmp .update
.down:
	mov ax,[Character.speed]
	add word[Character.y],ax
	jmp .update
