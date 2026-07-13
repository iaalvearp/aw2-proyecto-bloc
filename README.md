# ALFLY TRAVEL

## Descripción del proyecto

ALFLY TRAVEL es una aplicación desarrollada en Flutter para simular la reserva de boletos aéreos nacionales e internacionales. La aplicación permite crear reservas por pasos, validar datos ingresados por el usuario, generar un boleto simulado tipo boarding pass, consultar boletos mediante PIN de reserva y acceder como administrador para revisar reservas confirmadas.

## Objetivo

El objetivo del proyecto es aplicar el patrón de diseño BLoC en Flutter, separando la interfaz gráfica de la lógica de negocio. Además, se implementan validaciones con expresiones regulares, máscaras de entrada y persistencia local para reforzar conceptos prácticos de Programación Móvil 2.

## Tecnologías utilizadas

- Flutter
- Dart
- flutter_bloc
- flutter_animate
- shared_preferences
- JSON local
- Material Design

## Funcionalidades principales

- Creación de reservas por pasos.
- Selección de vuelos nacionales e internacionales.
- Validación de correo, documento, RUC, PIN, código de vuelo y código de reserva.
- Máscara para teléfono.
- PIN de reserva de 4 dígitos con mostrar/ocultar.
- Generación de boleto simulado tipo boarding pass.
- Consulta de boleto por documento, código de vuelo o código de reserva.
- Login administrador.
- Tabla/listado de reservas confirmadas.
- Detalle de reserva.
- Persistencia local con shared_preferences.

## Patrón BLoC aplicado

El patrón BLoC permite organizar la aplicación separando la interfaz gráfica de la lógica de negocio. En este proyecto, los eventos representan acciones del usuario, los estados representan la situación actual de la pantalla y los BLoC procesan eventos para emitir nuevos estados.

La UI solo muestra información y envía eventos, mientras que la lógica del formulario, el inicio de sesión y la búsqueda de reservas se mantiene separada en clases BLoC.

Los BLoC usados son:

- ReservaVueloBloc
- AccesoAdministradorBloc
- BusquedaReservasBloc

## Validaciones con regex

Las expresiones regulares se usan para validar:

- Email
- Cédula
- Pasaporte
- RUC
- Código de vuelo
- Código de reserva
- PIN de 4 dígitos

La cédula y el RUC se validan por formato en este MVP académico, no mediante algoritmo oficial tributario o civil.

## Máscaras de entrada

La aplicación utiliza máscaras y formateadores de entrada para mejorar la experiencia del usuario y reducir errores al escribir datos.

- El teléfono se formatea con espacios.
- El PIN se oculta como contraseña.
- El prefijo internacional se selecciona desde un dropdown.

## Persistencia local

Los vuelos iniciales se cargan desde archivos JSON ubicados en `assets/datos`. Las reservas confirmadas se guardan localmente usando `shared_preferences`, lo que permite mantener la información aunque se recargue la página durante la prueba.

En producción, este repositorio local podría reemplazarse por una API o base de datos real.

## Credenciales del administrador

Usuario:

```text
admin@alfly.travel
```

Contraseña:

```text
2026
```

## Cómo ejecutar el proyecto

Primero se deben instalar las dependencias:

```bash
flutter pub get
```

Luego se puede ejecutar el proyecto en modo web-server:

```bash
flutter run -d web-server
```

Al ejecutarlo con `web-server`, se debe copiar la URL local generada por Flutter y abrirla en el navegador.

## Estructura general del proyecto

- `modelos`: contiene las clases que representan vuelos, reservas, administrador y códigos telefónicos.
- `bloc`: contiene los eventos, estados y BLoC usados para reserva, acceso administrador y búsqueda.
- `pantallas`: contiene las interfaces principales de la aplicación.
- `repositorios`: contiene la lógica de carga y guardado local de datos.
- `utilidades`: contiene expresiones regulares, formateadores, generadores y configuración de ambiente.
- `assets/datos`: contiene los archivos JSON iniciales de vuelos y reservas.

## Flujo de prueba sugerido

1. Crear una reserva.
2. Confirmar la reserva.
3. Ver el boleto generado.
4. Volver al inicio.
5. Consultar el boleto con documento/código y PIN.
6. Iniciar sesión como administrador.
7. Buscar la reserva confirmada.
8. Abrir el detalle y volver a generar el boleto.

## Mejora futura

En una versión futura se puede implementar un tracker de abandono de reservas para analizar en qué paso los usuarios abandonan el proceso, en qué día, horario, clima, precio o ruta ocurre con mayor frecuencia. Esta lógica no se implementa en el MVP académico actual.

## Autor

Iván Alvear

## Institución

Tecnológico Universitario Espíritu Santo

## Materia

Programación Móvil 2

## Docente

Ing. Enrique Villalta

## Fecha

12 de julio de 2026
