<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class TrainingSchedules extends Model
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
    public $description;

    /**
     *
     * @var integer
     */
    public $training_date;

    /**
     *
     * @var integer
     */
    public $isActive;

    /**
     *
     * @var int
     */
    public $created_date;

    public function initialize()
    {
        $this->setConnectionService('dbMysql');

    }
}