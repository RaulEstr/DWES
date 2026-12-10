<?php

namespace App\Models;

use CodeIgniter\Model;

class MTipos extends Model
{
    protected $table            = 'tipos';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [ "tipo" ];

}
