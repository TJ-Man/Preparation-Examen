--1 
SELECT
    DATE(t.debut) AS jour,
    m.id AS id_moto,
    m.matriculation,
    l.id AS id_livreur,
    l.nom AS livreur
FROM tournees t
JOIN motos m ON t.id_moto = m.id
JOIN livreurs l ON t.id_livreur = l.id
GROUP BY
    DATE(t.debut),
    m.id,
    m.matriculation,
    l.id,
    l.nom
ORDER BY
    jour ASC,
    m.id ASC;
--1- a
SELECT
    DATE(t.debut) AS jour,
    m.id AS id_moto,
    m.matriculation,
    l.id AS id_livreur,
    l.nom AS livreur,
    COALESCE(SUM(tr.distance), 0) AS km_effectues
FROM tournees t
JOIN motos m ON t.id_moto = m.id
JOIN livreurs l ON t.id_livreur = l.id
LEFT JOIN trajets tr ON t.id_trajet = tr.id
GROUP BY
    DATE(t.debut),
    m.id,
    m.matriculation,
    l.id,
    l.nom
ORDER BY
    jour ASC,
    m.id ASC;

--1-b
SELECT
    DATE(t.debut) AS jour,
    m.id AS id_moto,
    m.matriculation,
    l.id AS id_livreur,
    l.nom AS livreur,
    COALESCE(SUM(tr.distance), 0) AS km_effectues,
    COALESCE(SUM(t.recette), 0) AS montant_recette
FROM tournees t
JOIN motos m ON t.id_moto = m.id
JOIN livreurs l ON t.id_livreur = l.id
LEFT JOIN trajets tr ON t.id_trajet = tr.id
GROUP BY
    DATE(t.debut),
    m.id,
    m.matriculation,
    l.id,
    l.nom
ORDER BY
    jour ASC,
    m.id ASC;
--1-c
SELECT
    DATE(t.debut) AS jour,
    m.id AS id_moto,
    m.matriculation,
    l.id AS id_livreur,
    l.nom AS livreur,
    COALESCE(SUM(tr.distance), 0) AS km_effectues,
    COALESCE(SUM(t.recette), 0) AS montant_recette,
    COALESCE(SUM(t.carburant), 0) AS montant_carburant
FROM tournees t
JOIN motos m ON t.id_moto = m.id
JOIN livreurs l ON t.id_livreur = l.id
LEFT JOIN trajets tr ON t.id_trajet = tr.id
GROUP BY
    DATE(t.debut),
    m.id,
    m.matriculation,
    l.id,
    l.nom
ORDER BY
    jour ASC,
    m.id ASC;
--2
SELECT
    m.id AS id_moto,
    m.matriculation,
    COALESCE(SUM(t.recette), 0) AS total_recette,
    COALESCE(SUM(t.carburant), 0) AS total_carburant,
    COALESCE(SUM(t.recette - t.carburant), 0) AS benefice_total
FROM motos m
LEFT JOIN tournees t ON t.id_moto = m.id
GROUP BY
    m.id,
    m.matriculation;

--3 
SELECT
    DATE(t.debut) AS jour,
    COALESCE(SUM(t.recette), 0) AS total_recette,
    COALESCE(SUM(t.carburant), 0) AS total_carburant,
    COALESCE(SUM(t.recette - t.carburant), 0) AS benefice_jour
FROM tournees t
GROUP BY
    DATE(t.debut);




