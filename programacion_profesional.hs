module Base where

data PaloEspanol = Espada | Basto | Oro | Copa 
                 deriving (Show, Eq)

-- Dejamos la puerta abierta para el mazo francés (Para una potencial Fase 2)
data PaloFrances = Corazon | Diamante | Trebol | Pica 
                 deriving (Show, Eq)

-- La carta deberia poder tomar cualquier palo en caso de ser una carta standard, caso contrario sería un comodín
data Carta palo = Normal palo Int 
                | Comodin 
                deriving (Show, Eq)

-- El mazo es una lista de cartas
type Mazo palo = [Carta palo]

-- estados para entender en que situación se encuentra el jugador en relación a la partida, si bien el empate no es un caso habitual lo agregamos por las dudas de que en algun juego se presente este estado
data EstadoJugador = Activo | Esperando | Ganador | Perdedor | Empatado
                   deriving (Show, Eq)
 
data Jugador datosJug = Jugador 
    Int               -- idJugador
    String            -- nombre
    Int               -- puntaje
    (Mazo palo)       -- mano
    (Mazo palo)       -- pozo
    EstadoJugador     -- estado
    deriving (Show, Eq)

data EstadoJuego palo metaJug datosJuego = EstadoJuego 
    [Jugador palo metaJug] -- jugadores
    (Mazo palo)            -- Cartas que se reparten para comenzar el juego, seria como el mazo principal
    (Mazo palo)            -- Cartas visibles con las que el jugador interactua (por ejemplo en la escoba de 15 o en la casita robada)
    (Mazo palo)            -- Cartas descartadas (por ejemplo en el Chinchon)
    Int                    -- Contador que indica a que jugador le toca participar
    datosJuego              -- atributos específicos del juego que se este jugando
    deriving (Show, Eq)

--Creamos 3 tipos de mazos diferentes con 40, 48 y 50 cartas ya el juego determina cual es el mazo que se usa
--Sin 8, 9 ni comodines
mazoEspanol40 :: Mazo PaloEspanol
mazoEspanol40 = [ Normal palo valor | palo  <- [Espada, Basto, Oro, Copa]
                                    , valor <- [1, 2, 3, 4, 5, 6, 7, 10, 11, 12] ]

--Sin comodines
mazoEspanol40 :: Mazo PaloEspanol
mazoEspanol40 = [ Normal palo valor | palo  <- [Espada, Basto, Oro, Copa]
                                    , valor <- [1, 2, 3, 4, 5, 6, 7, 10, 11, 12] ]

--Mazo completo
mazoEspanol50 :: Mazo PaloEspanol
mazoEspanol50 = [ Normal palo valor | palo  <- [Espada, Basto, Oro, Copa]
                                    , valor <- [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] ] 
                ++ [ Comodin, Comodin ]