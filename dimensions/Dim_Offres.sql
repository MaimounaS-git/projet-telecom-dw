CREATE TABLE Dim_Offres (
    ID_Offre INT PRIMARY KEY,
    Nom_Forfait VARCHAR(100),
    Type_Forfait VARCHAR(50),
    Prix_Mensuel DECIMAL(10,2),
    Validite_Jours INT,
    Volume_Data_Go INT,
    Minutes_Incluses INT,
    SMS_Inclus INT,
    Operateur VARCHAR(20)
);