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