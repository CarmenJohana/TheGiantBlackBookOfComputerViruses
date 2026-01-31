	org 100h
section .text

start:
	mov dx,msg;
	mov ah,09h;
	int 21h

	mov ax,4c00h;
	int 21h

section .data
	
	msg	db	"Hello world!$"

section .bss