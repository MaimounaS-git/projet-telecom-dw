# 📡 Projet 5 : Télécoms — CDR Analysis (ORANGE/FREE)

> Analyse des comportements d'appels et monétisation des services Data
>
> Projet de Data Warehouse

---

## 👥 Répartition du travail

| Membre   | Rôle                          | Dossier                   |
| -------- | ------------------------------ | ------------------------- |
| Membre 1 | Modélisation & Table de Faits | `modelisation/`         |
| Membre 2 | Tables de Dimensions           | `dimensions/`           |
| Membre 3 | KPIs : ARPU & Churn            | `kpi_arpu_churn/`       |
| Membre 4 | KPIs : Réseau & Data vs Voix  | `kpi_reseau_data_voix/` |

---

## 🗂️ Structure du projet

```
projet-telecom-dw/
│
├── README.md
│
├── modelisation/
│   ├── schema_etoile.png         ← Schéma en étoile (image)
│   ├── schema_etoile.sql         ← Script de création des tables
│   └── fait_consommation.sql     ← Table de faits
│
├── dimensions/
│   ├── dim_abonnes.sql
│   ├── dim_offres.sql
│   ├── dim_antennes.sql
│   ├── dim_heure.sql
│   └── dim_date.sql
│
├── kpi_arpu_churn/
│   ├── arpu_par_offre.sql        ← Revenu Moyen par Utilisateur
│   └── taux_churn.sql            ← Taux d'attrition abonnés data
│
├── kpi_reseau_data_voix/
│   ├── zones_saturees.sql        ← Zones géographiques saturées
│   └── data_vs_voix.sql          ← Part Data vs Voix dans le revenu
│
└── dashboard/
    └── rapport_final.pdf         ← Dashboard final (DG)
```

---

## 🏗️ Modélisation — Les 6 Tables

### Fait

* **`Fait_Consommation`** — Mesures : Durée Appel, Volume MB, Montant Recharge

### Dimensions

* **`Dim_Abonnés`** — Type (Postpayé/Prépayé), Date Activation, Ville
* **`Dim_Offres`** — Nom du Forfait, Prix, Validité
* **`Dim_Antennes`** — Localisation, Type (4G/5G), Capacité
* **`Dim_Heure`** — Heure, Tranche horaire (Nuit/Jour)
* **`Dim_Date`** — Jour, Semaine, Mois

---

## 📊 KPIs — Les 4 Questions du DG

1. **ARPU** — Quel est le Revenu Moyen par Utilisateur par offre ?
2. **Churn** — Quel est le taux d'attrition des abonnés data ?
3. **Saturation réseau** — Quelles sont les zones géographiques où le réseau est saturé ?
4. **Data vs Voix** — Quelle est la part de la Data vs Voix dans le revenu global ?

---

## 🔀 Workflow Git — Comment travailler

### 1. Cloner le repo (une seule fois)

```bash
git clone https://github.com/VOTRE_USER/projet-telecom-dw.git
cd projet-telecom-dw
```

### 2. Créer votre branche personnelle

```bash
# Remplacez "membre1-modelisation" par votre branche
git checkout -b membre1-modelisation
```

### 3. Travailler et sauvegarder

```bash
git add .
git commit -m "Ajout : table Fait_Consommation avec clés étrangères"
git push origin membre1-modelisation
```

### 4. Soumettre votre travail

* Aller sur GitHub → **Pull Requests** → **New Pull Request**
* Sélectionner votre branche → merger dans `main`
* Le chef de groupe valide ✅

---

## 📋 Règles du groupe

* ✅ **1 membre = 1 branche = 1 dossier**
* ✅ Commits clairs et réguliers (au moins 1 par séance)
* ❌ Ne pas modifier les fichiers des autres membres
* ❌ Ne pas pusher directement sur `main`

---

## 🌿 Branches du projet

| Branche                  | Membre         | Statut        |
| ------------------------ | -------------- | ------------- |
| `main`                 | Chef de groupe | 🔒 Protégée |
| `membre1-modelisation` | Membre 1       | 🔄 En cours   |
| `membre2-dimensions`   | Membre 2       | 🔄 En cours   |
| `membre3-arpu-churn`   | Membre 3       | 🔄 En cours   |
| `membre4-reseau-voix`  | Membre 4       | 🔄 En cours   |
