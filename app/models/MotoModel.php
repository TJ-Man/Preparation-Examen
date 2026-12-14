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
        $stmt = $this->db->query('SELECT * FROM moto LIMIT 1');
        return $stmt->fetch();
    }
}