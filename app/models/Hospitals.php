<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class Hospitals extends Model
{

    public $id;

    public $name;

    public $address;

    public $discount;


    public function initialize()
    {
        $this->setConnectionService('dbMysql');

    }
}