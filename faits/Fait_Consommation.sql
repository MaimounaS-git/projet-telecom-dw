CREATE TABLE Fait_Consommation (
    ID_Consommation INT PRIMARY KEY,
    ID_Abonne INT,
    ID_Offre INT,
    ID_Antenne INT,
    ID_Heure INT,
    ID_Date INT,
    Duree_Appel_Minutes DECIMAL(10,2),
    Volume_Data_MB DECIMAL(15,2),
    Montant_Recharge DECIMAL(10,2),
    Nombre_SMS INT,
    Type_Appel VARCHAR(20),
    FOREIGN KEY (ID_Abonne) REFERENCES Dim_Abonnes(ID_Abonne),
    FOREIGN KEY (ID_Offre) REFERENCES Dim_Offres(ID_Offre),
    FOREIGN KEY (ID_Antenne) REFERENCES Dim_Antennes(ID_Antenne),
    FOREIGN KEY (ID_Heure) REFERENCES Dim_Heure(ID_Heure),
    FOREIGN KEY (ID_Date) REFERENCES Dim_Date(ID_Date)
);
