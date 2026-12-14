<?php

namespace App\Models;

use CodeIgniter\Model;

class Mestados extends Model
{
    protected $table            = 'estados';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'object';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [ "estado" ];

}
