Proceso Monitoreo_Sensores
	Definir opcion_, n, i Como Entero
	Definir sumaCelsius, totalFahrenheit Como Real
	Definir bajos, normales, altos Como Entero
	Definir sensores Como Real
	Dimension sensores[100] // max 100 sensores por ejemplo
	
	// Inicializar variables
	n <- 0
	sumaCelsius <- 0
	bajos <- 0
	normales <- 0
	altos <- 0
	
	Repetir
		Limpiar Pantalla
		Escribir "========= MENU PRINCIPAL ========="
		Escribir "1. Ingresar lecturas de sensores"
		Escribir "2. Mostrar resumen"
		Escribir "3. Reiniciar lecturas"
		Escribir "4. Salir"
		Escribir "================================="
		Escribir "Seleccione una opción: "
		Leer opcion
		
		Segun opcion Hacer
			1:
				// Pedir cantidad de sensores
				Escribir "¿Cuántos sensores desea monitorear? (max 100): "
				Leer n
				
				sumaCelsius <- 0
				bajos <- 0
				normales <- 0
				altos <- 0
				
				Para i <- 1 Hasta n Con Paso 1 Hacer
					Repetir
						Escribir "Ingrese la lectura del sensor ", i, " (0 a 100 °C): "
						Leer sensores[i]
						Si sensores[i] < 0 O sensores[i] > 100 Entonces
							Escribir "?? Valor inválido. Debe estar entre 0 y 100."
						FinSi
					Hasta Que sensores[i] >= 0 Y sensores[i] <= 100
					
					// Acumular suma
					sumaCelsius <- sumaCelsius + sensores[i]
					
					// Clasificar
					Si sensores[i] < 20 Entonces
						bajos <- bajos + 1
					SiNo
						Si sensores[i] > 80 Entonces
							altos <- altos + 1
						SiNo
							normales <- normales + 1
						FinSi
					FinSi
				FinPara
				
				totalFahrenheit <- (sumaCelsius * 9/5) + 32
				Escribir "? Lecturas registradas correctamente."
				Esperar Tecla
				
			2:
				Si n = 0 Entonces
					Escribir "?? Aún no se han ingresado lecturas."
				SiNo
					Escribir "========= RESUMEN ========="
					Escribir "Sensores totales: ", n
					Escribir "Suma total en °C: ", sumaCelsius
					Escribir "Suma convertida a °F: ", totalFahrenheit
					Escribir "Sensores bajos (<20°C): ", bajos
					Escribir "Sensores normales (20-80°C): ", normales
					Escribir "Sensores altos (>80°C): ", altos
					Escribir "==========================="
				FinSi
				Esperar Tecla
				
			3:
				n <- 0
				sumaCelsius <- 0
				bajos <- 0
				normales <- 0
				altos <- 0
				Escribir "? Lecturas reiniciadas."
				Esperar Tecla
				
			4:
				Escribir "Gracias por usar el sistema de monitoreo."
				
			De Otro Modo:
				Escribir "?? Opción inválida. Intente de nuevo."
				Esperar Tecla
		FinSegun
	Hasta Que opcion = 4
	
FinProceso
