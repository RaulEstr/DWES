<?php

namespace App\Models;

use CodeIgniter\Model;

class MIncidencias extends Model
{
    protected $table            = 'incidencias';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [ "incidencia", "envio" ];

}
