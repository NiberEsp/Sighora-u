from dataclasses import dataclass
from typing import Iterable


@dataclass(frozen=True)
class Clase:
    cid: str
    curso: str
    docente: str
    aula: str
    dia: str
    inicio: int
    fin: int
    matriculados: int


@dataclass(frozen=True)
class Aula:
    aid: str
    capacidad: int


@dataclass(frozen=True)
class Estudiante:
    eid: str
    nombre: str
    notas: tuple[tuple[float, float], ...]
    asistencia_pct: float


class GestorAcademico:
    """Coordina entidades y reglas combinando objetos, comprehensions y funciones puras."""

    def __init__(
        self,
        aulas: Iterable[Aula],
        clases: Iterable[Clase],
        estudiantes: Iterable[Estudiante],
    ) -> None:
        self.aulas = {a.aid: a for a in aulas}
        self.clases = list(clases)
        self.estudiantes = list(estudiantes)

    @staticmethod
    def _se_cruzan(c1: Clase, c2: Clase) -> bool:
        return (
            c1.cid != c2.cid
            and c1.dia == c2.dia
            and c1.inicio < c2.fin
            and c2.inicio < c1.fin
        )

    def validar_horarios_y_aulas(self) -> list[str]:
        hallazgos: list[str] = []

        for c in self.clases:
            aula = self.aulas.get(c.aula)
            if aula and c.matriculados > aula.capacidad:
                hallazgos.append(
                    f"[CAPACIDAD] {c.cid} ({c.curso}) tiene {c.matriculados} alumnos en {c.aula} (cap. {aula.capacidad})"
                )

        n = len(self.clases)
        for i in range(n):
            for j in range(i + 1, n):
                c1, c2 = self.clases[i], self.clases[j]
                if self._se_cruzan(c1, c2):
                    if c1.docente == c2.docente:
                        hallazgos.append(
                            f"[DOCENTE] Cruce entre {c1.cid} y {c2.cid} ({c1.docente})"
                        )
                    if c1.aula == c2.aula:
                        hallazgos.append(
                            f"[AULA] Cruce entre {c1.cid} y {c2.cid} ({c1.aula})"
                        )

        return hallazgos

    @staticmethod
    def _promedio(notas: tuple[tuple[float, float], ...]) -> float:
        total_peso = sum(peso for _, peso in notas)
        if total_peso == 0:
            return 0.0
        return sum(nota * peso for nota, peso in notas) / total_peso

    def reporte_riesgo(self) -> list[dict[str, object]]:
        def evaluar(est: Estudiante) -> dict[str, object]:
            prom = round(self._promedio(est.notas), 2)
            asist = est.asistencia_pct
            if prom < 11.0 or asist < 70.0:
                nivel = "Riesgo alto"
            elif prom < 13.0 or asist < 80.0:
                nivel = "Observacion"
            else:
                nivel = "Normal"
            return {
                "id": est.eid,
                "nombre": est.nombre,
                "promedio": prom,
                "asistencia": asist,
                "estado": nivel,
            }

        return list(map(evaluar, self.estudiantes))


if __name__ == "__main__":
    sistema = GestorAcademico(
        aulas=[Aula("A101", 35), Aula("A102", 40)],
        clases=[
            Clase("CL1", "Lenguajes", "Ing. Perez", "A101", "Lunes", 8, 10, 35),
            Clase("CL2", "Redes", "Ing. Perez", "A102", "Lunes", 9, 11, 28),
            Clase("CL3", "BD", "Ing. Ruiz", "A101", "Lunes", 8, 10, 36),
        ],
        estudiantes=[
            Estudiante("E01", "Ana Torres", ((14.0, 0.5), (15.0, 0.5)), 90.0),
            Estudiante("E02", "Luis Quispe", ((9.0, 0.5), (10.0, 0.5)), 68.0),
            Estudiante("E03", "Carla Vega", ((12.0, 0.5), (12.5, 0.5)), 82.0),
        ],
    )

    print("=== Validaciones de Horarios y Aulas ===")
    for item in sistema.validar_horarios_y_aulas():
        print(item)

    print("\n=== Reporte de Riesgo Academico ===")
    for fila in sistema.reporte_riesgo():
        print(fila)