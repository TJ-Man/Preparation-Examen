create database if not exists livraison;
use livraison;

drop table if exists trajets;
drop table if exists tournees;
drop table if exists motos;
drop table if exists livreurs;
drop table if exists depots;
drop table if exists zones_livraison;

create table depots (
   id  int primary key auto_increment,
   nom varchar(20)
);

create table zones_livraison (
   id  int primary key auto_increment,
   nom varchar(20)
);

create table motos (
   id            int primary key auto_increment,
   matriculation varchar(20)
);

create table livreurs (
   id  int primary key auto_increment,
   nom varchar(20)
);

create table tournees (
   id         int primary key auto_increment,
   id_moto    int,
   id_livreur int,
   debut      datetime,
   fin        datetime,
   recette    int,
   carburant  int,
   constraint fk_tournee_moto foreign key ( id_moto )
      references motos ( id ),
   constraint fk_tournee_livreur foreign key ( id_livreur )
      references livreurs ( id )
);

create table trajets (
   id                int primary key auto_increment,
   id_depot          int,
   id_zone_livraison int,
   distance decimal(5, 2),
   constraint fk_trajet_depot foreign key ( id_depot )
      references depots ( id ),
   constraint fk_trajet_zone_livraison foreign key ( id_zone_livraison )
      references zones_livraison ( id )
);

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