<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class Directors extends Model
{
    public $id;

    public $name;

    public $designation;

    public $title;

    public $profile;

    public $email;

    public $original_name;

    public $file_name;

    public $extension;

    public $size;

    public $level;

    public $isActive;

    public $created_at;

    public $updated_at;


    public function beforeValidationOnCreate()
    {
        $this->created_at = date('Y-m-d');
        $this->isActive = 1;
    }

    public function beforeValidationOnUpdate()
    {
        if ($this->isActive == 0) {
            $this->level = 99;
        }
        $this->updated_at = date('Y-m-d');
    }

    public function initialize()
    {
        $this->setConnectionService('dbMysql');
    }
}