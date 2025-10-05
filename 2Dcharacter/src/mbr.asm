org 0x7c00

mov ah,0x00 
mov al,0x03 
int 0x10 

; it's necessary for DS points the correct segment, because it would be pointing to other segment. 
; By default, BX uses DS as its segment. [BX] == [DS:BX]
mov ax,0x0000
mov ds,ax

.load:
	mov si, .dap 
	mov dl, 0x80 ; first disk
	mov ah, 0x42 ; extended read (use dap)
	int 0x13     ; disk access
	jc .loading_error
	jmp 0x0000:0x7e00

.dap:
	db 0x10   ; packet size
	db 0x00	  ; reserved
	dw 0x0008 ; sectors to read
	dw 0x7e00 ; destination offset segment 
	dw 0x0000 ; destination memory segment
	dq 0x0000000000000001 ; read from lba 1

.loading_error:
	mov bx, .ERROR_MSG
	.print:
		cmp byte[bx],0
		je .end
		mov ah,0x0e
		mov al,byte[bx]
		int 0x10
		inc bx
		jmp .print

.end:
	jmp $

.ERROR_MSG db "it couldn't load", 0

times 510-($-$$) db 0
dw 0xaa55
