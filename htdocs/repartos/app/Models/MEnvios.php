<?php

namespace App\Models;

use CodeIgniter\Model;

class MEnvios extends Model
{
    protected $table            = 'envios';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [ "codigo", "direccion", "email", "telefono",
                                    "estado", "fecha_entrega", "instrucciones",
                                    "transportista", "cliente", "comision", "instrucciones_aceptadas" ];

    public function existeEnvio(string $codigo) {
        $envio = $this->where("codigo", $codigo)->find();

        if($envio) {
            return true;
        }
        else {
            return false;
        }

    }
}
