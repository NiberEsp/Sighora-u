data Clase = Clase
  { cid          :: String
  , curso        :: String
  , docente      :: String
  , aula         :: String
  , dia          :: String
  , horaInicio   :: Int
  , horaFin      :: Int
  , matriculados :: Int
  } deriving (Show, Eq)

data Aula = Aula
  { aid       :: String
  , capacidad :: Int
  } deriving (Show, Eq)

data Estudiante = Estudiante
  { eid           :: String
  , nombre        :: String
  , notas         :: [(Double, Double)]
  , asistenciaPct :: Double
  } deriving (Show, Eq)

seCruzan :: Clase -> Clase -> Bool
seCruzan c1 c2 =
  cid c1 /= cid c2 &&
  dia c1 == dia c2 &&
  horaInicio c1 < horaFin c2 &&
  horaInicio c2 < horaFin c1

detectarConflictos :: [Clase] -> [(String, String, String)]
detectarConflictos clases =
  [ (cid c1, cid c2, motivo)
  | c1 <- clases
  , c2 <- clases
  , cid c1 < cid c2
  , seCruzan c1 c2
  , motivo <- (if docente c1 == docente c2 then ["Cruce de docente"] else [])
           ++ (if aula c1 == aula c2 then ["Cruce de aula"] else [])
  ]

promedioPonderado :: [(Double, Double)] -> Double
promedioPonderado [] = 0.0
promedioPonderado pairs =
  let sumaPesos = sum (map snd pairs)
      sumaProd  = sum (map (\(n, p) -> n * p) pairs)
  in if sumaPesos == 0 then 0.0 else sumaProd / sumaPesos

clasificarRiesgo :: Estudiante -> (String, String, Double, Double)
clasificarRiesgo est =
  let prom  = promedioPonderado (notas est)
      asist = asistenciaPct est
      estado
        | prom < 11.0 || asist < 70.0 = "Riesgo alto"
        | prom < 13.0 || asist < 80.0 = "Observacion"
        | otherwise                   = "Normal"
  in (eid est, estado, prom, asist)

main :: IO ()
main = do
  let clases =
        [ Clase "CL1" "Lenguajes" "Ing. Perez" "A101" "Lunes" 8 10 35
        , Clase "CL2" "Redes"     "Ing. Perez" "A102" "Lunes" 9 11 28
        , Clase "CL3" "BD"        "Ing. Ruiz"  "A101" "Lunes" 8 10 36
        ]
      estudiantes =
        [ Estudiante "E01" "Ana Torres"  [(14.0, 0.5), (15.0, 0.5)] 90.0
        , Estudiante "E02" "Luis Quispe" [(09.0, 0.5), (10.0, 0.5)] 68.0
        , Estudiante "E03" "Carla Vega"  [(12.0, 0.5), (12.5, 0.5)] 82.0
        ]
  putStrLn "=== Conflictos de horario ==="
  print (detectarConflictos clases)
  putStrLn "=== Riesgo academico ==="
  mapM_ print (map clasificarRiesgo estudiantes)