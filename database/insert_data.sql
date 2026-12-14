use livraison;

insert into depots (nom) values
   ('Depot Nord'),
   ('Depot Sud');

insert into zones_livraison (nom) values
   ('Analakely'),
   ('Ivandry'),
   ('Ankorondrano'),
   ('Tanjombato');

insert into motos (matriculation) values
   ('1234 TBA'),
   ('5678 TBB'),
   ('9012 TBC'),
   ('3456 TBD');

insert into livreurs (nom) values
   ('Rakoto'),
   ('Rabe'),
   ('Andry'),
   ('Hery');
insert into trajets (id_depot, id_zone_livraison, distance) values
   (1, 1, 4.50),   -- Depot Nord -> Analakely
   (1, 2, 8.20),   -- Depot Nord -> Ivandry
   (1, 3, 5.10),   -- Depot Nord -> Ankorondrano
   (2, 1, 6.80),   -- Depot Sud  -> Analakely
   (2, 4, 3.90),   -- Depot Sud  -> Tanjombato
   (2, 2, 11.40);  -- Depot Sud  -> Ivandry

-- Cas particulier : livreur 1 (Rakoto) utilise moto 1 le 2026-11-10 et moto 2 le 2026-11-18
insert into tournees (id_moto, id_livreur, id_trajet, debut, fin, recette, carburant) values

   (1, 1, 1, '2026-11-10 08:00:00', '2026-11-10 10:30:00', 45000, 3000),
   (2, 2, 2, '2026-11-10 08:30:00', '2026-11-10 11:15:00', 62000, 4500),
   (3, 3, 5, '2026-11-10 14:00:00', '2026-11-10 16:00:00', 38000, 2500),

   (4, 4, 4, '2026-11-14 09:00:00', '2026-11-14 11:30:00', 51000, 3500),
   (1, 2, 3, '2026-11-14 13:30:00', '2026-11-14 16:00:00', 47000, 3200),
    
   --Même livreur (id_livreur = 1, Rakoto) sur une autre moto (id_moto = 2) à un autre jour
   (2, 1, 6, '2026-11-18 09:00:00', '2026-11-18 12:00:00', 74000, 5500),
   (3, 4, 1, '2026-11-18 14:00:00', '2026-11-18 16:30:00', 42000, 2800),

   (1, 1, 2, '2026-12-03 08:15:00', '2026-12-03 11:00:00', 58000, 4000),
   (2, 2, 4, '2026-12-03 09:00:00', '2026-12-03 11:20:00', 49000, 3300),
   (4, 3, 6, '2026-12-03 13:30:00', '2026-12-03 16:15:00', 69000, 5000),

   (3, 4, 3, '2026-12-09 08:30:00', '2026-12-09 10:45:00', 44000, 3000),
   (1, 3, 5, '2026-12-09 14:00:00', '2026-12-09 16:30:00', 41000, 2600);

-- Pannes (dont une qui chevauche novembre et décembre)
insert into panne (date_debut, date_fin) values
   ('2026-11-12 10:00:00', '2026-11-12 15:00:00'),
   ('2026-11-29 16:00:00', '2026-12-02 10:00:00'),
   ('2026-12-07 09:00:00', '2026-12-07 13:00:00');