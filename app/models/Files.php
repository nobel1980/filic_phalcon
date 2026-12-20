<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class Files extends Model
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
    public $report_quarter;

    /**
     *
     * @var integer
     */
    public $report_year;

    /**
     *
     * @var string
     */
    public $report_type;

    /**
     *
     * @var string
     */
    public $original_name;

    /**
     *
     * @var string
     */
    public $file_name;

    /**
     *
     * @var string
     */
    public $extension;

    /**
     *
     * @var int
     */
    public $size;

    /**
     *
     * @var int
     */
    public $category;

    public $status;

    /**
     *
     * @var date
     */
    public $created_at;

    /**
     *
     * @var date
     */
    public $updated_at;

    public function initialize()
    {
        $this->setConnectionService('dbMysql');

    }

    public function beforeValidationOnCreate()
    {
        $this->created_at = date('Y-m-d');

        $this->status = 1;
    }

    public function beforeValidationOnUpdate()
    {
        $this->updated_at = date('Y-m-d');
    }
}