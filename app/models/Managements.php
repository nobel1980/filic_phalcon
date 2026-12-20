<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class Managements extends Model
{
    /**
     *
     * @var integer
     */
    public $id;

    /**
     *
     * @var string
     */
    public $name;

    /**
     *
     * @var integer
     */
    public $designation;

    /**
     *
     * @var integer
     */
    public $title;

    /**
     *
     * @var string
     */
    public $profile;

    public $email;

    public $original_name;

    public $file_name;

    public $extension;

    public $size;

    public $level;

    public $active;

    public $created_at;

    public $updated_at;

    public function beforeValidationOnCreate()
    {
        $this->created_at = date('Y-m-d');
        //$this->active = 1;
    }

    public function beforeValidationOnUpdate()
    {
        if ($this->active == 0) {
            $this->level = 99;
        }
        $this->updated_at = date('Y-m-d');
    }

    public function initialize()
    {
        $this->setConnectionService('dbMysql');

    }
}