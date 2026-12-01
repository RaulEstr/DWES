<?php

namespace App\Models;

use CodeIgniter\Model;

class MImagenes extends Model
{
    protected $table            = 'imagenes';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = ["nombre", "producto"];


}
