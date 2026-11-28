/* Materia: Lenguajes de Interfaz - Unidad 4
; Practica 2: Programación híbrida entre C y ensamblador.
; Alumna: Frida Sofia Vega Vazquez
; Docente: Dr.Jose Luis Medina Jimenez
; Hora: 8 a 9 hrs*/

#include <stdio.h>                                    // Libreria estandar de C para usar printf en consola

int __stdcall sumar(int primero, int segundo);        // Prototipo de la funcion externa en ensamblador usando convenciòn stdcall

int main(void) {                                      // Funcion principal donde inicia la ejecucion del programa
	int primero = 1;                                  // Declara e inicializa el primer operando entero
	int segundo = 2;                                  // Declara e inicializa el segundo operando entero

	int resultado = sumar(primero, segundo);          // Llama al procedimiento en ensamblador y guarda el retorno (EAX)
	printf("Resultado: %d\n", resultado);             // Imprime en consola el valor devuelto por ensamblador

	return 0;                                         // Termina el programa indicando ejecucion exitosa al sistema operativo
}
