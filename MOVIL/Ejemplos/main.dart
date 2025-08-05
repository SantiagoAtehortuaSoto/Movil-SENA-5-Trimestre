import 'dart:io';
import 'dart:math';

// Menú de Opciones:
void main() {
  while (true) {
    print('\nMenú de Opciones:');
    print('1. Calcular distancia');
    print('2. Calcular promedio');
    print('3. Calcular puntaje de fútbol');
    print('4. Calcular planilla');
    print('5. Calcular hipotenusa');
    print('6. Convertir temperatura');
    print('0. Salir');
    stdout.write('Seleccione una opción: ');

    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        calcularDistancia();
        break;
      case '2':
        calcularPromedio();
        break;
      case '3':
        calcularPuntajeFutbol();
        break;
      case '4':
        calcularPlanilla();
        break;
      case '5':
        calcularHipotenusa();
        break;
      case '6':
        convertirTemperatura();
        break;  
      case '0':
        print('Saliendo del programa.');
        return;
      default:
        print('Opción no válida. Intente de nuevo.');
    }
  }
}

// Funciones para cada opción:

void calcularDistancia() {
  stdout.write('Ingrese la velocidad constante (m/s): ');
  double velocidad = double.parse(stdin.readLineSync()!);

  stdout.write('Ingrese el tiempo (s): ');
  double tiempo = double.parse(stdin.readLineSync()!);

  double distancia = velocidad * tiempo;

  print('La distancia recorrida es: $distancia metros');
}

void calcularPromedio() {
  stdout.write('Ingrese la primera nota parcial: ');
  double nota1 = double.parse(stdin.readLineSync()!);

  stdout.write('Ingrese la segunda nota parcial: ');
  double nota2 = double.parse(stdin.readLineSync()!);

  stdout.write('Ingrese la tercera nota parcial: ');
  double nota3 = double.parse(stdin.readLineSync()!);

  double promedio = (nota1 + nota2 + nota3) / 3;

  print('El promedio del semestre es: ${promedio.toStringAsFixed(2)}');
}

void calcularPuntajeFutbol() {
  stdout.write('Ingrese el número de partidos ganados: ');
  int ganados = int.parse(stdin.readLineSync()!);

  stdout.write('Ingrese el número de partidos perdidos: ');
  int perdidos = int.parse(stdin.readLineSync()!);

  stdout.write('Ingrese el número de partidos empatados: ');
  int empatados = int.parse(stdin.readLineSync()!);

  int puntajeTotal = (ganados * 3) + (empatados * 1);

  print('\nResumen del equipo:');
  print('Partidos ganados: $ganados');
  print('Partidos perdidos: $perdidos');
  print('Partidos empatados: $empatados');
  print('Puntaje total: $puntajeTotal puntos');
}

void calcularPlanilla() {
  stdout.write('Ingrese el nombre del empleado: ');
  String? nombre = stdin.readLineSync();

  stdout.write('Ingrese la cantidad de horas laboradas en el mes: ');
  double horas = double.parse(stdin.readLineSync()!);

  stdout.write('Ingrese la tarifa por hora: ');
  double tarifa = double.parse(stdin.readLineSync()!);

  double totalDevengado = horas * tarifa;

  print('\n--- Planilla del Empleado ---');
  print('Nombre del empleado: $nombre');
  print('Cantidad de horas laboradas: $horas');
  print('Total devengado: \$${totalDevengado.toStringAsFixed(2)}');
}

void calcularHipotenusa() {
  stdout.write('Ingrese el valor del primer cateto (a): ');
  double a = double.parse(stdin.readLineSync()!);

  stdout.write('Ingrese el valor del segundo cateto (b): ');
  double b = double.parse(stdin.readLineSync()!);

  double hipotenusa = sqrt(pow(a, 2) + pow(b, 2));

  print('La hipotenusa del triángulo rectángulo es: ${hipotenusa.toStringAsFixed(2)}');
}

void convertirTemperatura() {
  stdout.write('Ingrese la temperatura en grados Celsius (°C): ');
  double celsius = double.parse(stdin.readLineSync()!);

  double fahrenheit = (celsius * 1.8) + 32;

  print('$celsius°C equivalen a ${fahrenheit.toStringAsFixed(2)}°F');
}