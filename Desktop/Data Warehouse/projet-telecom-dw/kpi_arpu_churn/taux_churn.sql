-- ============================================================
-- MEMBRE 3 — KPI 2 : TAUX DE CHURN (Attrition des abonnés DATA)
-- ============================================================
--
-- DÉFINITION :
-- Le Churn (attrition) = % d'abonnés qui ont arrêté d'utiliser le service
-- pendant une période donnée.
--
-- FORMULE STANDARD :
-- Taux Churn (mois M) = 
--     (Nb abonnés résiliés pendant M) / (Nb abonnés actifs en début de M) × 100
--
-- DANS NOTRE MODÈLE :
-- - Un abonné est "churné" si date_resiliation IS NOT NULL (colonne Dim_Abonnes)
-- - On cible spécifiquement les abonnés DATA (offres type_service = 'Data' ou 'Mixte')
-- ============================================================

-- -------------------------------------------------------
-- REQUÊTE 2A : Taux de churn global des abonnés DATA
-- -------------------------------------------------------
WITH abonnes_data AS (
    -- Tous les abonnés ayant souscrit au moins une offre Data ou Mixte
    SELECT DISTINCT
        a.id_abonne,
        a.statut,
        a.type_abonne,
        a.date_resiliation
    FROM Dim_Abonnes a
    JOIN Fait_Consommation f ON f.id_abonne = a.id_abonne
    JOIN Dim_Offres o        ON f.id_offre  = o.id_offre
    WHERE o.type_service IN ('Data', 'Mixte')
),
stats AS (
    SELECT
        COUNT(*)                                        AS total_abonnes_data,
        COUNT(*) FILTER (WHERE statut = 'Churne')      AS nb_churnes,
        COUNT(*) FILTER (WHERE statut = 'Actif')       AS nb_actifs
    FROM abonnes_data
)
SELECT
    total_abonnes_data,
    nb_churnes,
    nb_actifs,
    ROUND(nb_churnes::NUMERIC / NULLIF(total_abonnes_data, 0) * 100, 2) AS taux_churn_pct
FROM stats;

-- -------------------------------------------------------
-- REQUÊTE 2B : Taux de churn mensuel (évolution dans le temps)
-- -------------------------------------------------------
WITH resiliations_par_mois AS (
    SELECT
        EXTRACT(YEAR  FROM a.date_resiliation)::INT AS annee,
        EXTRACT(MONTH FROM a.date_resiliation)::INT AS mois,
        COUNT(*)                                     AS nb_resiliations
    FROM Dim_Abonnes a
    JOIN Fait_Consommation f ON f.id_abonne = a.id_abonne
    JOIN Dim_Offres o        ON f.id_offre  = o.id_offre
    WHERE a.date_resiliation IS NOT NULL
      AND o.type_service IN ('Data', 'Mixte')
    GROUP BY
        EXTRACT(YEAR  FROM a.date_resiliation),
        EXTRACT(MONTH FROM a.date_resiliation)
),
base_par_mois AS (
    -- Abonnés actifs au début de chaque mois (approximation)
    SELECT
        EXTRACT(YEAR  FROM f.id_date::TEXT::DATE)::INT AS annee,   
        EXTRACT(MONTH FROM f.id_date::TEXT::DATE)::INT AS mois,
        COUNT(DISTINCT f.id_abonne)                    AS nb_actifs_mois
    FROM Fait_Consommation f
    JOIN Dim_Offres o ON f.id_offre = o.id_offre
    WHERE o.type_service IN ('Data', 'Mixte')
    GROUP BY
        EXTRACT(YEAR  FROM f.id_date::TEXT::DATE),
        EXTRACT(MONTH FROM f.id_date::TEXT::DATE)
)
SELECT
    b.annee,
    b.mois,
    b.nb_actifs_mois,
    COALESCE(r.nb_resiliations, 0)                    AS nb_resiliations,
    ROUND(
        COALESCE(r.nb_resiliations, 0)::NUMERIC
        / NULLIF(b.nb_actifs_mois, 0) * 100
    , 2)                                               AS taux_churn_mensuel_pct
FROM base_par_mois b
LEFT JOIN resiliations_par_mois r
    ON b.annee = r.annee AND b.mois = r.mois
ORDER BY b.annee, b.mois;

-- -------------------------------------------------------
-- REQUÊTE 2C : Churn par type d'abonné (Prépayé vs Postpayé)
-- -------------------------------------------------------
SELECT
    a.type_abonne,
    COUNT(*)                                            AS total_abonnes,
    COUNT(*) FILTER (WHERE a.statut = 'Churne')        AS nb_churnes,
    COUNT(*) FILTER (WHERE a.statut = 'Actif')         AS nb_actifs,
    ROUND(
        COUNT(*) FILTER (WHERE a.statut = 'Churne')::NUMERIC
        / NULLIF(COUNT(*), 0) * 100
    , 2)                                                AS taux_churn_pct
FROM Dim_Abonnes a
JOIN Fait_Consommation f ON f.id_abonne = a.id_abonne
JOIN Dim_Offres o        ON f.id_offre  = o.id_offre
WHERE o.type_service IN ('Data', 'Mixte')
GROUP BY a.type_abonne
ORDER BY taux_churn_pct DESC;

-- -------------------------------------------------------
-- REQUÊTE 2D : Churn par offre (quelle offre perd le plus d'abonnés ?)
-- -------------------------------------------------------
SELECT
    o.nom_forfait,
    o.type_service,
    COUNT(DISTINCT f.id_abonne)                        AS total_utilisateurs,
    COUNT(DISTINCT f.id_abonne) FILTER (
        WHERE a.statut = 'Churne'
    )                                                   AS nb_churnes,
    ROUND(
        COUNT(DISTINCT f.id_abonne) FILTER (
            WHERE a.statut = 'Churne'
        )::NUMERIC
        / NULLIF(COUNT(DISTINCT f.id_abonne), 0) * 100
    , 2)                                                AS taux_churn_offre_pct
FROM Fait_Consommation f
JOIN Dim_Abonnes a ON f.id_abonne = a.id_abonne
JOIN Dim_Offres  o ON f.id_offre  = o.id_offre
WHERE o.type_service IN ('Data', 'Mixte')
GROUP BY o.id_offre, o.nom_forfait, o.type_service
ORDER BY taux_churn_offre_pct DESC;

-- -------------------------------------------------------
-- REQUÊTE 2E : Profil des abonnés churnes (analyse comportementale)
-- -------------------------------------------------------
SELECT
    a.type_abonne,
    a.ville,
    o.nom_forfait,
    AVG(f.volume_mb)                                   AS volume_mb_moyen,
    AVG(f.duree_appel_sec)                             AS duree_appel_sec_moyen,
    COUNT(*)                                           AS nb_evenements_avant_churn
FROM Fait_Consommation f
JOIN Dim_Abonnes a ON f.id_abonne = a.id_abonne
JOIN Dim_Offres  o ON f.id_offre  = o.id_offre
WHERE a.statut = 'Churne'
GROUP BY a.type_abonne, a.ville, o.nom_forfait
ORDER BY nb_evenements_avant_churn DESC;
