Informe: Estrategia de automatización para API Usuarios (Karate)

Objetivo
  Automatizar pruebas de la API de Usuarios de Serverest para cubrir endpoints CRUD.

Estrategia
  - Tests independientes: cada escenario crea y maneja su propio set de datos.
  - Validaciones: status HTTP y JSON Schema.
  - Casos: positivos y negativos (duplicados, ids inexistentes, entradas inválidas).
  - Reuso: generador de datos central en `karate-config.js`.

Patrones
  - Test Data Builder
  - Arrange-Act-Assert
  - Idempotencia (limpieza o validación de eliminación)
  - Encapsulamiento de configuración
