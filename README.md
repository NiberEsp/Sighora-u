# SIGHORA-U — Sistema de Planificación de Horarios y Detección de Riesgo Académico

Proyecto final del curso de **Lenguajes de Programación**, desarrollado bajo tres paradigmas para comparar su expresividad, modelado y ejecución: **Funcional (Haskell)**, **Lógico (SWI-Prolog)** y **Multiparadigma (Python)**.

## Estructura del Proyecto

- `data/`: Datos de prueba en formato JSON (`clases_ejemplo.json` y `estudiantes_ejemplo.json`).
- `docs/`: Informe técnico completo (`informe_proyecto_final_SIGHORA-U.md`).
- `funcional/`: Implementación funcional pura en Haskell (`sighora.hs`).
- `logica/`: Reglas y hechos declarativos en Prolog (`sighora.pl`).
- `multiparadigma/`: Implementación multiparadigma en Python (`sighora.py`).
- `presentation/`: Material de exposición / diapositivas del proyecto.

## Cómo Ejecutar Cada Paradigma

### 1. Paradigma Multiparadigma (Python)
```powershell
python multiparadigma\sighora.py