% SIGHORA-U - Prototipo en Programacion Logica (SWI-Prolog)
% Hechos: aula(IdAula, Capacidad)
aula('A101', 35).
aula('A102', 40).

% Hechos: clase(IdClase, Curso, Docente, Aula, Dia, HoraInicio, HoraFin, Matriculados)
clase('CL1', 'Lenguajes', 'Ing. Perez', 'A101', 'Lunes', 8, 10, 35).
clase('CL2', 'Redes',     'Ing. Perez', 'A102', 'Lunes', 9, 11, 28).
clase('CL3', 'BD',        'Ing. Ruiz',  'A101', 'Lunes', 8, 10, 36).

% Hechos: estudiante(IdEst, Nombre, Promedio, AsistenciaPct)
estudiante('E01', 'Ana Torres',  14.5,  90.0).
estudiante('E02', 'Luis Quispe', 9.5,   68.0).
estudiante('E03', 'Carla Vega',  12.25, 82.0).

% Regla: dos clases se solapan en horario si comparten dia e intervalan horas
se_cruzan(C1, C2) :-
    clase(C1, _, _, _, Dia, I1, F1, _),
    clase(C2, _, _, _, Dia, I2, F2, _),
    C1 @< C2,
    I1 < F2,
    I2 < F1.

% Regla: conflicto de docente por cruce horario
conflicto_docente(C1, C2, Docente) :-
    se_cruzan(C1, C2),
    clase(C1, _, Docente, _, _, _, _, _),
    clase(C2, _, Docente, _, _, _, _, _).

% Regla: conflicto de aula por cruce horario
conflicto_aula(C1, C2, Aula) :-
    se_cruzan(C1, C2),
    clase(C1, _, _, Aula, _, _, _, _),
    clase(C2, _, _, Aula, _, _, _, _).

% Regla: excede capacidad del aula
excede_capacidad(ClaseId, Matriculados, Capacidad) :-
    clase(ClaseId, _, _, AulaId, _, _, _, Matriculados),
    aula(AulaId, Capacidad),
    Matriculados > Capacidad.

% Regla: clasificacion de riesgo academico
riesgo_academico(Id, Nombre, 'Riesgo alto') :-
    estudiante(Id, Nombre, Prom, Asist),
    (Prom < 11.0 ; Asist < 70.0), !.

riesgo_academico(Id, Nombre, 'Observacion') :-
    estudiante(Id, Nombre, Prom, Asist),
    (Prom < 13.0 ; Asist < 80.0), !.

riesgo_academico(Id, Nombre, 'Normal') :-
    estudiante(Id, Nombre, _, _).