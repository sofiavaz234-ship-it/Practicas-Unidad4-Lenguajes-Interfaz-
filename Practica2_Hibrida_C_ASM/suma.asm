; =================================================================================================
; Materia: Lenguajes de Interfaz - Unidad 4
; Practica 2: Programación híbrida entre C y ensamblador.
; Alumna: Frida Sofia Vega Vazquez
; Docente: Dr. Jose Luis Medina Jimenez
; Hora: 8 a 9 hrs
; =================================================================================================
INCLUDE Irvine32.inc
option casemap:none                                   ; Hace que MASM distinga entre mayusculas y minusculas en los nombres

.code                                             
sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD      ; Declara el procedimiento publico con dos parametros enteros con signo de 32 bits
	mov eax, primero                                  ; Copia el valor del primer parametro (1) al registro acumulador EAX
	add eax, segundo                                  ; Suma el valor del segundo parametro (2) al contenido de EAX
	ret                                               ; Regresa el control a C devolviendo el resultado almacenado en EAX
sumar ENDP                                            ; Marca el fin del procedimiento sumar

END                                                   ; Indica el fin del modulo ensamblador (sin punto de entrada porque main esta en C)
