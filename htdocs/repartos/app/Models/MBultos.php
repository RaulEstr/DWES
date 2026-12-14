<?php

namespace App\Models;

use CodeIgniter\Model;

class MBultos extends Model
{
    protected $table            = 'bultos';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [ "peso", "fragil", "urgente", "envio" ];

}
