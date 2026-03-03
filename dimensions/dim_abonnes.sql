CREATE TABLE Dim_Abonnes (
    ID_Abonne INT PRIMARY KEY,
    Numero_Tel VARCHAR(15) UNIQUE,
    Type_Abonne VARCHAR(20),
    Date_Activation DATE,
    Ville VARCHAR(100),
    Region VARCHAR(100),
    Sexe CHAR(1),
    Age INT,
    Statut VARCHAR(20),
    Date_Derniere_Activite DATE
);