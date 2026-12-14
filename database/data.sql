
-- 1. depots
insert into depots (nom) values ('depot nord');
insert into depots (nom) values ('depot sud');

-- 2. zones de livraison
insert into zones_livraison (nom) values ('centre ville');
insert into zones_livraison (nom) values ('zone industrielle');
insert into zones_livraison (nom) values ('quartier est');

-- 3. motos
insert into motos (matriculation) values ('1234-tba');
insert into motos (matriculation) values ('5678-tbc');
insert into motos (matriculation) values ('9012-tbd');

-- 4. livreurs
insert into livreurs (nom) values ('rakoto');
insert into livreurs (nom) values ('rabe');
insert into livreurs (nom) values ('soa');

insert into tournees (id_moto, id_livreur, debut, fin, recette, carburant)
values (1, 1, '2026-12-10 08:15:00', '2026-12-10 12:30:00', 85000, 12000);

insert into tournees (id_moto, id_livreur, debut, fin, recette, carburant)
values (2, 2, '2026-12-10 13:30:00', '2026-12-10 17:45:00', 110000, 15000);

insert into tournees (id_moto, id_livreur, debut, fin, recette, carburant)
values (1, 3, '2026-12-11 08:00:00', '2026-12-11 11:50:00', 94000, 13500);

insert into trajets (id_depot, id_zone_livraison) values (1, 1);
insert into trajets (id_depot, id_zone_livraison) values (1, 3);
insert into trajets (id_depot, id_zone_livraison) values (2, 2);