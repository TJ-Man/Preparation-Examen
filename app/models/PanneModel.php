<?php

namespace app\models;

use PDO;

class PanneModel
{
    public function __construct(private PDO $db)
    {
    }
    public function save(int $idMoto, string $debut, string $fin){
        $sql = 'INSERT INTO pannes (date_debut, date_fin, id_moto)
                VALUES (:date_debut, :date_fin, :id_moto)';
        $stmt = $this->db->prepare($sql);

        $stmt->execute([
            'date_debut' => str_replace('T', ' ', $debut),
            'date_fin'   => str_replace('T', ' ', $fin),
            'id_moto'    => $idMoto,
        ]);
    }

}