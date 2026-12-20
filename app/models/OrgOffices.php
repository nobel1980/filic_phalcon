<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;
use Phalcon\Mvc\Model\Validator\Uniqueness;


class OrgOffices extends Model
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
    public $office_code;

    /**
     * @var string
     */
    public $name;



    /**
     * @var string
     */
    public $incharge;

    /**
     * @var string
     */
    public $mobile;

    /**
     *
     * @var string
     */
    public $address;

    public $created_at;

    public $updated_at;

    public function beforeValidationOnCreate()
    {
        $this->created_at = date('Y-m-d');
    }

    public function beforeValidationOnUpdate()
    {
        $this->updated_at = date('Y-m-d');
    }
    public function initialize()
    {
        $this->setConnectionService('dbMysql');
    }
}