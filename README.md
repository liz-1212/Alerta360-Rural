# Alerta360 Rural

Aplicación móvil desarrollada con Flutter y Dart para apoyar a productores agrícolas de Tarija en el registro y seguimiento de daños ocasionados por fenómenos climáticos.

## Objetivo
Facilitar el registro de daños agrícolas y conservar la información localmente para consultarla incluso cuando exista conectividad limitada.

## Tecnologías
- Flutter y Dart
- SQLite mediante sqflite
- flutter_bloc
- Equatable
- UUID
- Crypto

## Funcionalidades desarrolladas
- Registro de productores.
- Inicio de sesión.
- Base de datos local.
- Modelo de reportes agrícolas.
- Repositorios para operaciones CRUD.
- Gestión de eventos y estados mediante BLoC.
- Interfaz móvil para Android.

## Estructura del proyecto
- `lib/models`: modelos de datos.
- `lib/data/database`: configuración de SQLite.
- `lib/data/repositories`: acceso a datos.
- `lib/bloc`: eventos, estados y lógica BLoC.
- `lib/screens`: pantallas de la aplicación.

## Ejecución
1. Instalar Flutter.
2. Descargar o clonar el repositorio.
3. Ejecutar `flutter pub get`.
4. Conectar un dispositivo Android.
5. Ejecutar `flutter run`.

## Estado del proyecto
Primera versión en desarrollo. Se continúa trabajando en la validación del CRUD desde la interfaz y en el módulo Active Recall.

## Proyecto académico
Materia: Aplicaciones Móviles I  
Proyecto: Alerta360 Rural  
Gestión: 2026
