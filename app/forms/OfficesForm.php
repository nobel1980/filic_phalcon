<?php

namespace Filic\Forms;

use Phalcon\Forms\Form;
use Phalcon\Forms\Element\Text;
use Phalcon\Forms\Element\Check;
use Phalcon\Forms\Element\Hidden;
use Phalcon\Forms\Element\Select;
use Phalcon\Validation\Validator\PresenceOf;

use Filic\Models\offices;
use Filic\Models\OfficeTypes;
use Filic\Models\Divisions;
use Filic\Models\Districts;
use Filic\Models\Subdistricts;

class OfficesForm extends Form
{

    public function initialize($entity = null, $options = null)
    {
        if (isset($options['edit']) && $options['edit']) {
            $id = new Hidden('id');
        } else {
            $id = new Text('id');
        }

        $this->add($id);
      /*
        $this->add(new Select('business', array(
            '1' => 'Ekok',
            '2' => 'Sarbojonin'
        )));*/

        $name = new Text('name', array(
            'placeholder' => 'Offices name'
        ));
        $this->add($name);

        $this->add(new Select('office_type_id', OfficeTypes::find(), array(
            'using' => array('id', 'name'),
            'useEmpty' => false,
            'required' => 'true',
            'onchange' => "showParent(this.value,'parent_id')"
        )));

        $this->add(new Select('parent_id', offices::find(array('order' => 'office_type_id')), array(
            'using' => array('id', 'name'),
            'useEmpty' => true
        )));

        $bid = new Text('businessId');
        $this->add($bid);

        $address1 = new Text('address1',array('class'=>'input-xlarge'));
        $this->add($address1);

        $address2 = new Text('address2',array('class'=>'input-xlarge'));
        $this->add($address2);

        $postcode = new Text('postcode');
        $this->add($postcode);

        $phone = new Text('phone');
        $this->add($phone);

        $exist = new Check('exist',array('value'  => 1));
        $this->add($exist);

        $this->add(new Select('div_id', Divisions::find(), array(
            'using' => array('id', 'name'),
            'useEmpty' => true,
            'emptyText' => '--Please, choose one--',
            'emptyValue' => '',
            'onchange' => "showDistrict(this.value,'dis_id')"
        )));


        $this->add(new Select('dis_id', Districts::find(), array(
            'using' => array('id', 'name'),
            'useEmpty' => true,
            'emptyText' => '--Please, choose one--',
            'emptyValue' => '',
            'required' => 'true',
            'onchange' => "showSubDistrict(this.value,'sub_id')"
        )));

        $this->add(new Select('sub_id', Subdistricts::find(), array(
            'using' => array('id', 'name'),
            'order' => 'dis_id',
            'useEmpty' => true,
            'required' => 'true',
            'emptyText' => '--Please, choose one--'
        )));

        $lat = new Text('lat');
        $this->add($lat);

        $lng = new Text('lng');
        $this->add($lng);

        $phone = new Text('phone');
        $this->add($phone);

        $this->add(new Text('email',array('class'=>'input-xlarge')));

    }

}