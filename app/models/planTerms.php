<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class planTerms extends Model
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

    public $term;

    public $age_min;

    public $age_max;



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