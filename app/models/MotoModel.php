<?php

namespace app\models;

use PDO;

class MotoModel
{
    public function __construct(private PDO $db)
    {
    }

    public function getMoto()
    {
        $stmt = $this->db->query('SELECT * FROM motos LIMIT 1');
        return $stmt->fetch();
    }
    public function findAll(): array
    {
        return $this->db->query('SELECT * FROM motos ORDER BY id')->fetchAll();
    }
}