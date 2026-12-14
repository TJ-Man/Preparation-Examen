create database if not exists livraison;
use livraison;

drop table if exists trajet;
drop table if exists tournee;
drop table if exists moto;
drop table if exists livreur;
drop table if exists depot;
drop table if exists zone_livraison;

create table depot (
   id  int primary key auto_increment,
   nom varchar(20)
);

create table zone_livraison (
   id  int primary key auto_increment,
   nom varchar(20)
);

create table moto (
   id            int primary key auto_increment,
   matriculation varchar(20)
);

create table livreur (
   id  int primary key auto_increment,
   nom varchar(20)
);

create table tournee (
   id         int primary key auto_increment,
   id_moto    int,
   id_livreur int,
   debut      datetime,
   fin        datetime,
   recette    int,
   carburant  int,
   constraint fk_tournee_moto foreign key ( id_moto )
      references moto ( id ),
   constraint fk_tournee_livreur foreign key ( id_livreur )
      references livreur ( id )
);

create table trajet (
   id                int primary key auto_increment,
   id_depot          int,
   id_zone_livraison int,
   constraint fk_trajet_depot foreign key ( id_depot )
      references depot ( id ),
   constraint fk_trajet_zone_livraison foreign key ( id_zone_livraison )
      references zone_livraison ( id )
);

-- 1. depots
insert into depot (nom) values ('depot nord');
insert into depot (nom) values ('depot sud');

-- 2. zones de livraison
insert into zone_livraison (nom) values ('centre ville');
insert into zone_livraison (nom) values ('zone industrielle');
insert into zone_livraison (nom) values ('quartier est');

-- 3. motos
insert into moto (matriculation) values ('1234-tba');
insert into moto (matriculation) values ('5678-tbc');
insert into moto (matriculation) values ('9012-tbd');

-- 4. livreurs
insert into livreur (nom) values ('rakoto');
insert into livreur (nom) values ('rabe');
insert into livreur (nom) values ('soa');

insert into tournee (id_moto, id_livreur, debut, fin, recette, carburant)
values (1, 1, '2026-12-10 08:15:00', '2026-12-10 12:30:00', 85000, 12000);

insert into tournee (id_moto, id_livreur, debut, fin, recette, carburant)
values (2, 2, '2026-12-10 13:30:00', '2026-12-10 17:45:00', 110000, 15000);

insert into tournee (id_moto, id_livreur, debut, fin, recette, carburant)
values (1, 3, '2026-12-11 08:00:00', '2026-12-11 11:50:00', 94000, 13500);

insert into trajet (id_depot, id_zone_livraison) values (1, 1);
insert into trajet (id_depot, id_zone_livraison) values (1, 3);
insert into trajet (id_depot, id_zone_livraison) values (2, 2);