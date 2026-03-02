-- ============================================================
-- MEMBRE 3 — KPI 1 : ARPU (Average Revenue Per User)
-- Revenu Moyen par Utilisateur par offre
-- ============================================================
-- 
-- DÉFINITION :
-- ARPU = Revenu Total généré par une offre / Nombre d'abonnés actifs sur cette offre
-- Période de référence : mensuelle ou annuelle
--
-- FORMULE :
-- ARPU (offre X, mois M) = SUM(montant_recharge) / COUNT(DISTINCT id_abonne)
--                          WHERE offre = X AND mois = M AND abonné actif
-- ============================================================

-- -------------------------------------------------------
-- REQUÊTE 1A : ARPU global par offre (sur toute la période)
-- -------------------------------------------------------
SELECT
    o.nom_forfait,
    o.type_service,
    o.prix_fcfa                                             AS prix_forfait_fcfa,
    COUNT(DISTINCT f.id_abonne)                             AS nb_abonnes_actifs,
    COALESCE(SUM(f.montant_recharge), 0)                   AS revenu_total_fcfa,
    ROUND(
        COALESCE(SUM(f.montant_recharge), 0)
        / NULLIF(COUNT(DISTINCT f.id_abonne), 0)
    , 2)                                                    AS arpu_fcfa
FROM Dim_Offres o
LEFT JOIN Fait_Consommation f
    ON f.id_offre = o.id_offre
   AND f.montant_recharge IS NOT NULL   -- Gestion des valeurs NULL (10% intentionnels)
GROUP BY
    o.id_offre,
    o.nom_forfait,
    o.type_service,
    o.prix_fcfa
ORDER BY arpu_fcfa DESC;

-- -------------------------------------------------------
-- REQUÊTE 1B : ARPU mensuel par offre (drill-down temporel)
-- -------------------------------------------------------
SELECT
    d.nom_mois,
    d.annee,
    o.nom_forfait,
    o.type_service,
    COUNT(DISTINCT f.id_abonne)                             AS nb_abonnes_actifs,
    COALESCE(SUM(f.montant_recharge), 0)                   AS revenu_mensuel_fcfa,
    ROUND(
        COALESCE(SUM(f.montant_recharge), 0)
        / NULLIF(COUNT(DISTINCT f.id_abonne), 0)
    , 2)                                                    AS arpu_mensuel_fcfa
FROM Fait_Consommation f
JOIN Dim_Offres o  ON f.id_offre = o.id_offre
JOIN Dim_Date   d  ON f.id_date  = d.id_date
WHERE f.montant_recharge IS NOT NULL
GROUP BY
    d.annee, d.mois, d.nom_mois,
    o.id_offre, o.nom_forfait, o.type_service
ORDER BY
    d.annee, d.mois, arpu_mensuel_fcfa DESC;

-- -------------------------------------------------------
-- REQUÊTE 1C : ARPU par type d'abonné (Prépayé vs Postpayé)
-- -------------------------------------------------------
SELECT
    a.type_abonne,
    o.nom_forfait,
    COUNT(DISTINCT f.id_abonne)                             AS nb_abonnes,
    COALESCE(SUM(f.montant_recharge), 0)                   AS revenu_total_fcfa,
    ROUND(
        COALESCE(SUM(f.montant_recharge), 0)
        / NULLIF(COUNT(DISTINCT f.id_abonne), 0)
    , 2)                                                    AS arpu_fcfa
FROM Fait_Consommation f
JOIN Dim_Abonnes a ON f.id_abonne = a.id_abonne
JOIN Dim_Offres  o ON f.id_offre  = o.id_offre
WHERE f.montant_recharge IS NOT NULL
  AND a.statut = 'Actif'
GROUP BY
    a.type_abonne,
    o.id_offre, o.nom_forfait
ORDER BY
    a.type_abonne, arpu_fcfa DESC;

-- -------------------------------------------------------
-- REQUÊTE 1D : TOP 5 offres par ARPU (synthèse pour dashboard)
-- -------------------------------------------------------
SELECT
    o.nom_forfait,
    o.type_service,
    ROUND(
        COALESCE(SUM(f.montant_recharge), 0)
        / NULLIF(COUNT(DISTINCT f.id_abonne), 0)
    , 2)                                                    AS arpu_fcfa,
    RANK() OVER (ORDER BY
        COALESCE(SUM(f.montant_recharge), 0)
        / NULLIF(COUNT(DISTINCT f.id_abonne), 0) DESC
    )                                                       AS rang
FROM Fait_Consommation f
JOIN Dim_Offres o ON f.id_offre = o.id_offre
WHERE f.montant_recharge IS NOT NULL
GROUP BY
    o.id_offre, o.nom_forfait, o.type_service
ORDER BY rang
LIMIT 5;
