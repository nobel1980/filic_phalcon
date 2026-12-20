<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;


class ProductBenefits extends Model
{
    /**
     *
     * @var integer
     */
    public $id;

    public $product_id;
    /**
     *
     * @var string
     */
    public $title;

    /**
     *
     * @var string
     */
    public $title_bn;

    /**
     *
     * @var string
     */
    public $description;

    /**
     *
     * @var string
     */
    public $description_bn;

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
        $this->created_at = time();
    }

    public function beforeValidationOnUpdate()
    {
        $this->modified_at_at = time();
    }

    public function initialize()
    {
        $this->setConnectionService('dbMysql');

        $this->belongsTo('product_id', __NAMESPACE__ . '\Products', 'id', array(
            'alias' => 'Products'
        ));

    }
}