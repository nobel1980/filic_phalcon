<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class planPremiums extends Model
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
    public $plan_id;

    /**
     *
     * @var integer
     */
    public $age;

    public $rate;

    public $term;

     /**
     *
     * @var int
     */
    public $created_at;

    /**
     *
     * @var int
     */
    public $modified_at;

    public function beforeValidationOnCreate()
    {
        // Timestamp the confirmaton
        $this->created_at = time();
    }

    public function initialize()
    {
        $this->setConnectionService('dbMysql');

    }
}