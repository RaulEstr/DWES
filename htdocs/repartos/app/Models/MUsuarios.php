<?php

namespace App\Models;

use CodeIgniter\Model;

class MUsuarios extends Model
{
    protected $table            = 'usuarios';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [ "email", "password", "tipo" ];

    public function existeUsuario(string $email) {
        $usuario = $this->where("email", $email)->find();

        if($usuario) {
            return true;
        }
        else {
            return false;
        }

    }
}
