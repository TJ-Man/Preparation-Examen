<?php
namespace App\Models;

use PDO;

/** Accès à la table etudiant : tout le SQL est ici. */
class EtudiantModel
{
    public function __construct(private PDO $db) {}

    public function findAll(): array
    {
        return $this->db->query('SELECT * FROM etudiant ORDER BY id')->fetchAll();
    }

    public function find(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM etudiant WHERE id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
    public function save(String $nom ,String $prenom ,String $email , String $promo){
        $sql = 'INSERT INTO etudiant (nom, prenom, email, promo)
                VALUES (:nom, :prenom, :email, :promo)';
        $stmt = $this->db->prepare($sql);
        return $stmt->execute([
            'nom'    => trim($nom),
            'prenom' => trim($prenom),
            'email'  => trim($email),
            'promo'  => trim($promo),
        ]);
    }
    public function modifier(int $id, string $nom, string $prenom, string $email, string $promo)
    {
        $sql = 'UPDATE etudiant
                SET nom = :nom, prenom = :prenom, email = :email, promo = :promo
                WHERE id = :id';
        $id = (int) ($_POST['id'] ?? 0);
        $stmt = $this->db->prepare($sql);

        return $stmt->execute([
            'id'     => $id,
            'nom'    => trim($nom),
            'prenom' => trim($prenom),
            'email'  => trim($email),
            'promo'  => trim($promo),
        ]);
    }
    public function supprimer(int $id)
    {
        $sql ='DELETE FROM etudiant WHERE id = (:id)';
        $stmt = $this->db->prepare($sql);
        return $stmt ->execute(['id' => $id]);
    }
}
