# Informe de Proyecto Final: Sistema SIGHORA-U

**Curso:** Lenguajes de Programación  
**Proyecto:** Sistema de Planificación de Horarios, Asignación de Aulas y Detección Temprana de Riesgo Académico (SIGHORA-U)  
**Integrantes:** Niber Yorji Espinoza Santos*
**Fecha:** Diciembre de 2026  

---

## 1. Título del proyecto
**Sistema de Planificación de Horarios, Asignación de Aulas y Detección Temprana de Riesgo Académico (SIGHORA-U)**

---

## 2. Descripción de la problemática identificada
En instituciones educativas con alta rotación de asignaturas, docentes y aulas, la gestión manual o fragmentada de la programación académica y del seguimiento estudiantil genera problemas frecuentes:

* **Cruces de horarios y recursos:** Asignación simultánea de un mismo docente o una misma aula a distintos cursos en franjas horarias que se solapan.
* **Desajuste de capacidad en aulas:** Asignación de cursos a espacios cuya capacidad no coincide con el número de estudiantes inscritos.
* **Detección tardía del riesgo académico:** La revisión consolidada de notas y asistencias suele realizarse tarde, dificultando acciones preventivas a tiempo.
* **Reglas dispersas y poca trazabilidad:** Las condiciones de compatibilidad y alerta académica suelen manejarse de forma manual o en hojas separadas.

Por ello, es necesaria una solución de software que valide reglas y restricciones, calcule indicadores académicos de manera consistente y permita comparar cómo distintos paradigmas de programación resuelven cada parte del problema.

---

## 3. Objetivo general del sistema
Desarrollar y evaluar prototipos de software para el sistema **SIGHORA-U** —orientado a la planificación de horarios, validación de aulas y detección temprana de riesgo académico— aplicando los paradigmas de **programación funcional**, **programación lógica** y **multiparadigma**, para contrastar sus ventajas, limitaciones y pertinencia.

---

## 4. Usuarios o beneficiarios
* **Coordinación académica:** Valida horarios sin cruces y asigna aulas según su capacidad, reduciendo errores operativos.
* **Docentes y tutores:** Consultan cronogramas coherentes y reciben alertas tempranas de estudiantes con bajo rendimiento o faltas frecuentes.
* **Estudiantes:** Cuentan con horarios confiables y avisos oportunos sobre su situación académica.
* **Equipo desarrollador y evaluadores:** Analizan la aplicación práctica de los tres paradigmas sobre el mismo problema y contrastan sus fortalezas y límites.

---

## 5. Requerimientos funcionales
* **RF1 — Registro y consulta de entidades:** Registrar, listar y consultar cursos, docentes, aulas, franjas horarias y datos académicos de estudiantes (notas y asistencia).
* **RF2 — Validación de restricciones y reglas:** Detectar cruces de horario por docente o aula, comprobar capacidad de aula y evaluar reglas de riesgo académico.
* **RF3 — Cálculo de métricas académicas:** Calcular promedios ponderados, porcentajes de asistencia y clasificación de estado académico sin alterar los datos originales.
* **RF4 — Generación de reportes y horarios:** Mostrar resultados de validación de horarios/aulas y listados de estudiantes según su nivel de riesgo.

---

## 6. Datos de entrada, procesos y resultados esperados

### Datos de entrada
* **Recursos y horarios:** Identificador, nombre, capacidad y aula de cada clase; docente asignado; día, hora de inicio, hora de fin y cantidad de matriculados.
* **Datos académicos:** Identificador y nombre del estudiante, notas con su peso/ponderación y porcentaje de asistencia.
* **Reglas y umbrales:** Criterios de solapamiento horario, límite de capacidad del aula y umbrales de promedio y asistencia para clasificar el riesgo.

### Procesos
1. **Carga y estructuración:** Organización de aulas, clases y estudiantes en estructuras adecuadas a cada paradigma.
2. **Evaluación de restricciones:** Verificación de cruces de horario, exceso de cupo y reglas de riesgo académico.
3. **Cálculo y transformación:** Obtención de promedios ponderados y clasificación de estados mediante operaciones limpias.
4. **Salida de resultados:** Presentación de conflictos detectados y reportes de riesgo académico.

### Resultados esperados
* **Validación de horarios y aulas:** Identificación clara de cruces por docente o aula y casos donde los matriculados superan la capacidad.
* **Reporte de riesgo académico:** Clasificación de estudiantes (por ejemplo: *Normal*, *Observación* o *Riesgo alto*) junto con sus valores calculados.
* **Análisis comparativo:** Conclusiones técnicas sobre dónde destaca y dónde se limita cada paradigma.

---

## 7. Justificación de cómo se aplicarán los tres paradigmas
* **Programación funcional:** Se aplica especialmente al **cálculo de métricas y transformación de datos (RF3)** mediante funciones puras e inmutabilidad, evitando modificar los datos originales y facilitando resultados predecibles. Su limitación principal aparece al manejar estados cambiantes o búsquedas combinatorias complejas.
* **Programación lógica:** Se aplica especialmente a la **validación de restricciones y reglas (RF2)** —como cruces de horario, capacidad de aulas y reglas de riesgo— mediante hechos, reglas y consultas declarativas. Su limitación principal se nota en cálculos numéricos intensivos o en el manejo de entradas/salidas y estructuras más extensas.
* **Programación multiparadigma:** Se aplica para integrar el flujo general del sistema (**RF1–RF4**), combinando estructuras/objetos para organizar las entidades con funciones para procesar datos y reglas de validación. Su ventaja es la flexibilidad práctica; su limitación es que, sin orden, puede mezclarse código de forma inconsistente.

---

## 8. Tabla comparativa de los tres paradigmas

| Criterio | Programación Funcional | Programación Lógica | Multiparadigma |
| :--- | :--- | :--- | :--- |
| **Idea central** | Funciones puras, inmutabilidad y transformación de datos. | Hechos, reglas y consultas declarativas. | Combinación de objetos/estado, funciones y estructuras de control. |
| **Dónde aporta más** | Promedios, asistencia, filtros y cálculos sin efectos secundarios. | Detección de cruces, validación de reglas y deducción de condiciones. | Integración completa del sistema y manejo práctico de datos y salidas. |
| **Principales límites** | Menos directo para estado mutable o búsquedas combinatorias complejas. | Menos natural para cálculos numéricos pesados o E/S compleja. | Puede volverse desordenado si no se mantienen convenciones claras. |
| **Pertinencia en SIGHORA-U** | Alta en procesamiento y transformación de métricas (RF3). | Alta en reglas y validación de restricciones (RF2). | Alta en la integración general del prototipo (RF1–RF4). |