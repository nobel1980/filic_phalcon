<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;
use Phalcon\Mvc\Model\Validator\Uniqueness;


class Offices extends Model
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
     * @var string
     */
    public $parent_id;

    /**
     *
     * @var string
     */
    public $office_type_id;

    /**
     *
     * @var string
     */
    public $business_id;

    /**
     *
     * @var string
     */
    public $business_type;

    /**
     *
     * @var string
     */
    public $phone;

    /**
     *
     * @var string
     */
    public $phone2;

    /**
     *
     * @var string
     */
    public $email;

    /**
     *
     * @var string
     */
    public $address1;

    public $address2;

    public $postcode;

    public $sub_id;

    public $dis_id;

    public $div_id;

    public $lat;

    public $lng;

    public $incharge_ekok;

    public $incharge_sb;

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

        $this->belongsTo('office_type_id',  __NAMESPACE__ . '\office_types', 'id', array(
            'alias' => 'officeType',
            'reusable' => true
        ));

        $this->belongsTo('id',  __NAMESPACE__ . '\Addresses', 'id', array(
            'alias' => 'addresses',
            'reusable' => true
        ));

        $this->belongsTo('div_id',  __NAMESPACE__ . '\Divisions', 'id', array(
            'alias' => 'Divisions',
            'reusable' => true
        ));

        $this->belongsTo('dis_id',  __NAMESPACE__ . '\Districts', 'id', array(
            'alias' => 'Districts',
            'reusable' => true
        ));

        $this->belongsTo('sub_id',  __NAMESPACE__ . '\Subdistricts', 'id', array(
            'alias' => 'Subdistricts',
            'reusable' => true
        ));
    }
}