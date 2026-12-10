<?php

namespace App\Models;

use CodeIgniter\Model;

class MTransportistas extends Model
{
    protected $table            = 'transportistas';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [ "usuario", "nombre", "comision_minima" ];

}
