<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;
use Phalcon\Utils\Slug;

class Products extends Model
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
     * @var integer
     */
    public $parent;

    public $slug;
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

    public function beforeValidation()
    {
        if ($this->slug == '') {
            //$this->slug = Slug::generate($this->title) . '-' . $this->id;
            $slug = Slug::generate("testing slug");
            var_dump($slug);
        }
    }
    public function initialize()
    {
        $this->setConnectionService('dbMysql');

        $this->hasMany('id', __NAMESPACE__ . '\ProductCriteria', 'product_id', array(
            'alias' => 'ProductCriteria',
            'foreignKey' => array(
                'message' => 'Product can not be deleted from the system'
            )
        ));

        $this->hasMany('id', __NAMESPACE__ . '\ProductBenefits', 'product_id', array(
            'alias' => 'ProductBenefits',
            'foreignKey' => array(
                'message' => 'Product can not be deleted from the system'
            )
        ));
    }
}