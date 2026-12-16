# Lineamientos del Proyecto (CodeIgniter)

## Alcance Estricto de Carpetas
SOLO tienes permitido leer, analizar, crear o modificar archivos dentro de las siguientes rutas relativas del proyecto:
- `app/controllers/`
- `app/core/`
- `app/helpers/`
- `app/libraries/`
- `app/models/`
- `app/services/`
- `app/logs/`
- `themes/`

## Restricciones Obligatorias
- NO leas, escanees ni modifiques archivos fuera de las carpetas listadas arriba (ignora por completo `system/`, `vendor/`, `writable/`, `public/`, `node_modules/` o archivos `.env`).
- Respeta la arquitectura existente: separa la lógica de negocio en `app/services/`, el acceso a datos en `app/models/` y mantén los controladores en `app/controllers/` limpios.