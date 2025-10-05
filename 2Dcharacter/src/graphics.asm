Graphics:

	.paint_background:
		mov al,[.background_color]
		mov byte[.color],al
		mov word[.y],0
		mov word[.x],0
		mov word[.width],320
		mov word[.height],200
		jmp .prepareSegmentedAddr

	.paint_rectangle:		
	
		; this prepares the segmented address(es:di) to then paint
		.prepareSegmentedAddr:
				mov ax,0xa000
				mov es,ax
				mov di,0

				mov al,[.color]
				mov dx,[.x]
				mov cx,[.y]
			.setY:
				cmp cx,0
				je .setX
				add di,320
				dec cx
				jmp .setY
			.setX:
				cmp dx,0
				je .paint
			 	inc di
				dec dx
				jmp .setX
				
		.paint:
			; this is necessary to adjust the first cycle of the loop
			add di,[.width]
			sub di,320
			;

			mov cx,[.height]
			.loopY:
				cmp cx,0
				je .return
				dec cx
				
				; for each line to be painted, dx needs to be reseted. dx works as a counter, so its value is lost
				mov dx,[.width]  
				;

				add di,320
				sub di,[.width]
				.loopX:
					cmp dx,0
					je .loopY
					stosb
					dec dx
					jmp .loopX

	.return:
		ret		

; counters
; dx -> x
; cx -> y

.color db 0
.x dw 0
.y dw 0
.height dw 0
.width dw 0

.background_color db 0
