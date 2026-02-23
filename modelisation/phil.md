📌 Objectif du projet

Ce projet consiste à concevoir un Data Warehouse Télécom basé sur les CDR (Call Detail Records) afin de :

Analyser la consommation des abonnés

Calculer l’ARPU

Étudier le churn

Identifier la saturation des antennes

Comparer les revenus Voix vs Data

Nous avons choisi une modélisation en schéma en étoile, adaptée aux analyses décisionnelles.

⭐ Pourquoi tout est dans un seul fichier schema_etoile.sql ?

Dans le projet, toutes les tables (dimensions + table des faits) sont regroupées dans un seul fichier SQL.

🎯 Raison 1 : Simplicité d’exécution

Sur VS Code, la commande :

SOURCE fichier.sql;

ne fonctionne pas comme dans le terminal MySQL.

Donc au lieu d’avoir plusieurs fichiers à exécuter un par un,
nous avons regroupé toutes les instructions dans :

schema_etoile.sql

Ce choix permet :

✔ Une exécution en une seule fois

✔ Moins d’erreurs

✔ Moins de confusion

✔ Plus simple pour le travail en groupe

🎯 Raison 2 : Bonne pratique académique

Pour un projet universitaire :

Le correcteur peut exécuter le script en une seule fois

Le modèle est reproductible facilement

La structure est claire

🏗 Structure du Schéma en Étoile
📌 Table centrale
🔵 Fait_Consommation

Contient les mesures :

durée d’appel

volume data

montant de recharge

type de consommation

📦 Tables dimensions

Dim_Abonnes

Dim_Offres

Dim_Antennes

Dim_Date

Dim_Heure

Chaque dimension est reliée à la table des faits.

🎯 Granularité choisie

Une ligne dans la table des faits représente :

Une consommation d’un abonné, pour une offre donnée, sur une antenne donnée, à une date et heure précise.

Cette granularité permet :

Le calcul précis des KPIs

Les agrégations par mois, par antenne, par type

L’analyse stratégique

💻 Comment exécuter le projet sur VS Code (Étape par étape)
🟢 Étape 1 : Installer MySQL

Assurez-vous d’avoir :

MySQL installé

Une base de données créée

Exemple :

CREATE DATABASE telecom_dw;
USE telecom_dw;
🟢 Étape 2 : Ouvrir VS Code

Ouvrir le dossier du projet

Ouvrir le fichier :

schema_etoile.sql
🟢 Étape 3 : Se connecter à la base

Avec une extension SQL (ex: MySQL extension) :

Cliquer sur "Connect"

Choisir la base telecom_dw

🟢 Étape 4 : Exécuter le script

Sélectionner tout le contenu du fichier :

Ctrl + A

Puis cliquer sur :

Run Query

Ou bouton ▶️ selon l’extension.

🟢 Étape 5 : Vérifier les tables

Exécuter :

SHOW TABLES;

Vous devriez voir :

Dim_Abonnes

Dim_Offres

Dim_Antennes

Dim_Date

Dim_Heure

Fait_Consommation

📊 Pourquoi le modèle est en étoile ?

Parce qu’il :

Sépare les faits des dimensions

Optimise les requêtes analytiques

Simplifie les calculs de KPI

Est adapté aux outils BI (Power BI, Tableau, etc.)
