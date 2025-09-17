# Karate - Automatización API Usuarios (Serverest)

## Resumen
Suite de pruebas automatizadas para la API de Usuarios de Serverest (https://serverest.dev) implementada con **Karate DSL**.

## Requisitos
- Java 11+
- Maven
- Conexión a internet (para alcanzar https://serverest.dev)

## Estructura
```
karate-serverest/
├─ pom.xml
├─ karate-config.js
├─ src/test/resources/features/users/*.feature
├─ src/test/resources/data/usuario-schema.json
├─ src/test/resources/js/data-generator.js
```

## Ejecutar tests
Desde la raíz del proyecto:
```bash
mvn test
```

Para ejecutar un feature específico:
```bash
mvn -Dkarate.options="--tags @smoke" test
```

## Notas
- Ajusta timeouts y baseUrl en `karate-config.js` si necesitas otro entorno (staging).
- Si la API cambia respuestas o rutas, actualiza los feature files y el schema.
