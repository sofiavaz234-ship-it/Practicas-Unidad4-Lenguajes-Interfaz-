; =================================================================================================
; Materia: Lenguajes de Interfaz - Unidad 4
; Practica 1: Posicionamiento del cursor y cambio de colores en consola
; Alumna: Frida Sofia Vega Vazquez
; Docente: Dr. Jose Luis Medina Jimenez
; Hora: 8 a 9 hrs
; =================================================================================================
INCLUDE Irvine32.inc

.data 
	aviso BYTE "Presione una tecla para continuar",0    ; Cadena inicial para pausar
	mensajeInicio BYTE "ABCD",0                         ; Cadena de prueba de 4 caracteres
	reemplazo BYTE "XY",0                               ; Cadena corta para sobrescribir

.code
main PROC
	mov eax, yellow +(0001b*16)      ; Carga en EAX texto amarillo (14) sobre fondo azul (1 * 16)
	call setTextColor                ; Aplica la combinacion de colores a la consola
	call Clrscr                      ; Limpia la pantalla para pintar el fondo azul completo

	mov edx, OFFSET aviso            ; Apunta EDX a la direccion de la cadena aviso
	call WriteString                 ; Imprime el aviso en pantalla
	call readChar                    ; Espera a que el usuario presione una tecla

	mov dl, 60                       ; Carga la columna 60 en DL
	mov dh, 20                       ; Carga la fila 20 en DH
	call Gotoxy                      ; Mueve el cursor a la posicion (60, 20)

	mov edx, OFFSET mensajeInicio    ; Apunta EDX a la cadena "ABCD"
	call WriteString                 ; Imprime "ABCD" a partir de la columna 60
	call readChar                    ; Pausa hasta presionar una tecla

	mov dl, 61                       ; Carga la columna 61 en DL (encima de la letra 'B')
	mov dh, 20                       ; Mantiene la fila 20 en DH
	call Gotoxy                      ; Reposiciona el cursor en (61, 20)
	call readChar                    ; Pausa antes de cambiar el color

	mov eax, red + (black*16)        ; Carga en EAX texto rojo (4) sobre fondo negro (0 * 16)
	call setTextcolor                ; Cambia el color activo de escritura
	call readChar                    ; Pausa antes de sobrescribir

	mov edx, OFFSET reemplazo        ; Apunta EDX a la cadena "XY"
	call WriteString                 ; Sobrescribe "BC" con "XY" en color rojo
	call readChar                    ; Pausa final antes de cerrar el programa

	exit                            
main ENDP

END main                            
