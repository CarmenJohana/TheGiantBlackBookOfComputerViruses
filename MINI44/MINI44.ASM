FNAME	EQU	9EH
	
	org	100h
	
start:
	mov	ah,4eh;
	mov	dx,COM_FILE;
	int 21h
	
search_lp:
	jc	done;
	mov	ax,3d01h;
	mov	dx,FNAME;
	int	21h

	xchg	ax,bx;
	mov	ah,40h;
	mov	cl,44;
	mov	dx,100h;
	int	21h

	mov ah,3eh;
	int	21h
	
	mov	ah,4fh;
	int	21h
	jmp	search_lp;
done:
	ret

section .data
	
	COM_FILE	db	'*.COM',0
section .bss