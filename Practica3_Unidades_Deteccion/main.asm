; Practica 3 - Consulta de unidades de almacenamiento
; Lenguajes de Interfaz - Unidad 4
; Alumna: Frida Sofia Vega Vazquez
; Horario: 8:00 - 9:00 am
; Docente: Dr. Jose Luis Medina Jimenez

INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL      ; Convencion de llamada STDCALL para obtener la mascara de unidades

.data 
	titulo BYTE "UNIDADES DISPONIBLES", 0
	aviso  BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
	salida BYTE "PRESIONE ESC PARA TERMINAR", 0
	unidad BYTE "A:\", 0
	mascara DWORD ?

.code
main PROC
Actualizar:
	call Clrscr                     ; Limpiar pantalla
	mov edx, OFFSET titulo          ; Desplegamos titulo
	call WriteString
	call Crlf

	INVOKE GetLogicalDrives         ; Se almacenan en EAX los valores de la mascara
	cmp eax, 0                      ; Para saber si realmente hizo una lectura correcta
	je ErrorLectura

	mov mascara, eax
	mov unidad, 'A'                 ; Reinicia la letra de unidad en 'A'
	
Revisar:                            ; Se encarga de revisar si esta encendido ese bit
	test mascara, 1
	jz Siguiente                    ; Si el bit es 0, pasa a la siguiente letra

	mov edx, OFFSET unidad
	call WriteString
	call Crlf

Siguiente:
	shr mascara, 1                  ; Desplaza un bit a la derecha
	inc unidad                      ; Pasa a la siguiente letra

	cmp unidad, 'Z'
	jbe Revisar

Esperar:                            ; Espera cualquier tecla menos ESC para actualizar
	call Crlf
	mov edx, OFFSET aviso           ; Muestra el aviso para conectar o retirar USB
	call WriteString
	call Crlf

	mov edx, OFFSET salida          ; Muestra el mensaje para salir con ESC
	call WriteString
	call Crlf

	call ReadChar                   ; Lee una tecla del teclado (queda en AL)
	cmp al, 27                      ; Compara con 27 (codigo ASCII de la tecla ESC)
	je Salir                        ; Si presiono ESC, termina el programa
	jmp Actualizar                  ; Si presiono cualquier otra tecla, vuelve a actualizar

ErrorLectura:
	mov edx, OFFSET titulo          ; Si fallo la lectura, muestra aviso y espera tecla
	call WriteString
	call Crlf						; Salto de linea

Salir:
	exit 
main ENDP

END main
