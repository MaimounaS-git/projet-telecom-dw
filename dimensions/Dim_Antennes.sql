CREATE TABLE Dim_Antennes (
    ID_Antenne INT PRIMARY KEY,
    Code_Antenne VARCHAR(20),
    Ville VARCHAR(100),
    Region VARCHAR(100),
    Capacite_Max_Users INT,
    Statut VARCHAR(20)
);