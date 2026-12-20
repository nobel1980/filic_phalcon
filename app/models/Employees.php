<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;

class Employees extends Model
{
    /**
     *
     * @var integer
     */
    public $id;

    /**
     *
     * @var integer
     */
    public $emp_id;

    /**
     *
     * @var string
     */
    public $name;

    /**
     *
     * @var integer
     */
    public $designation_id;

    /**
     *
     * @var integer
     */
    public $designation_code;

    /**
     *
     * @var varchar
     */
    public $mobile;

    /**
     *
     * @var varchar
     */
    public $phone;

    /**
     *
     * @var varchar
     */
    public $email;

    public $office_id;

    public $office_type;

    public $original_name;

    public $file_name;

    public $extension;

    public $size;

    public $active;

    public $note;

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

    public function validation()
    {

    }

    public function initialize()
    {
        $this->setConnectionService('dbMysql');

        $this->belongsTo('designation_id',  __NAMESPACE__ . '\Designations', 'id', array(
            'alias' => 'designation',
            'reusable' => true
        ));

        $this->belongsTo('office_id',  __NAMESPACE__ . '\Offices', 'id', array(
            'alias' => 'office',
            'reusable' => true
        ));
    }
}