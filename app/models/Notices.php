<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class Notices extends Model
{
    public $id;

    public $title;

    public $description;

    public $isHome;

    public $isActive;

    public $created_at;

    public $modified_at;

    public function initialize()
    {
        $this->setConnectionService('dbMysql');

    }
}