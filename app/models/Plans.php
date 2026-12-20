<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class Plans extends Model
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
    public $title;

    /**
     *
     * @var integer
     */
    public $min_age;

    public $max_age;

    public $terms;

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