CREATE TABLE Dim_Date (
    ID_Date INT PRIMARY KEY,
    Date_Complete DATE,
    Jour INT,
    Mois INT,
    Annee INT,
    Trimestre INT,
    Nom_Mois VARCHAR(20),
    Jour_Semaine VARCHAR(20),
    Semaine_Annee INT,
    Est_Weekend BOOLEAN,
    Est_Jour_Ferie BOOLEAN
);