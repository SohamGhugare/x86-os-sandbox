; Prints the character 'P'
mov ah, 0x0e
mov al, 'P'
int 0x10

jmp $
times 510-($-$$) db 0
db 0x55, 0xaa