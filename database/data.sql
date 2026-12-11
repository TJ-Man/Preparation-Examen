create table depot (
   id  number(2) primary key,
   nom varchar(20)
);

create table zone_livraison (
   id  number(2) primary key,
   nom varchar(20)
);

create table moto (
   id            number(2) primary key,
   matriculation varchar(20)
);
create table livreur (
   id  number(2) primary key,
   nom varchar(20)
);

create table tournee (
   id         number(2) primary key,
   id_moto    number(2),
   id_livreur number(2),
   debut      date,
   fin        date,
   recette    number(6),
   carburant  number(6),
   constraint fk_tournee_moto foreign key ( id_moto )
      references moto ( id ),
   constraint fk_tournee_livreur foreign key ( id_livreur )
      references livreur ( id )
);
create table trajet (
   id                number(2) primary key,
   id_depot          number(2),
   id_zone_livraison number(2),
   constraint fk_trajet_depot foreign key ( id_depot )
      references depot ( id ),
   constraint fk_trajet_zone_livraison foreign key ( id_zone_livraison )
      references zone_livraison ( id )
);