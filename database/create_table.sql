   drop database if exists livraison;
   create database livraison;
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

create table tournees (
   id         int primary key auto_increment,
   id_moto    int,
   id_livreur int,
   id_trajet int,
   debut      datetime,
   fin        datetime,
   recette    int,
   carburant  int,
   constraint fk_tournee_moto foreign key ( id_moto )
      references motos ( id ),
   constraint fk_tournee_livreur foreign key ( id_livreur )
      references livreurs ( id ),
   constraint fk_tournee_trajet foreign key ( id_trajet )
      references trajets ( id )
);

   create table pannes ( 
      id int primary key auto_increment,
      date_debut datetime,
      date_fin datetime ,
      id_moto int ,
      constraint fk_panne_moto foreign key ( id_moto )
      references motos ( id )
   );