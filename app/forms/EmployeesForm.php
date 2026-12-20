<?php

namespace Filic\Forms;

use Phalcon\Forms\Form;
use Phalcon\Forms\Element\Text;
use Phalcon\Forms\Element\Hidden;
use Phalcon\Forms\Element\Select;
use Phalcon\Validation\Validator\PresenceOf;
use Phalcon\Validation\Validator\Email;
use Phalcon\Validation\Validator\StringLength;
use Phalcon\Validation\Validator\Numericality;

use Filic\Models\Designations;
use Filic\Models\Offices;
use Filic\Models\OfficeTypes;

class EmployeesForm extends Form
{

    public function initialize($entity = null, $options = null)
    {
        if (isset($options['edit']) && $options['edit']) {
            $id = new Hidden('id');
        } else {
            $id = new Text('id');
        }

        $this->add($id);


        $name = new Text('name', array(
            'class' => 'input-xlarge',
            'placeholder' => 'Employee name'
        ));
        $this->add($name);

        $emp_id = new Text('emp_id');
        $this->add($emp_id);

        $this->add(new Select('designation_id', Designations::find(), array(
            'using' => array('id', 'name'),
            'order' => 'id ASC',
            'useEmpty' => false
        )));

        $designation_code = new Text('designation_code');

        $designation_code->addValidators(array(
            new PresenceOf(array(
                'message' => 'The designation code is required'
            ))
        ));

        $this->add($designation_code);

        $mobile = new Text('mobile', array(
            'maxlength' => 12
        ));
        $this->add($mobile);

        $mobile->addValidators(array(
         new StringLength(array(
             'max' => 12,
             'min' => 11,
             'messageMaximum' => 'Mobile number is too long, should be 12 digit',
             'messageMinimum' => 'Mobile number is too short, should be 11 digit'
         )),
        new Numericality(
            [
                "message" => ":field must be numeric",
            ]
        )
        ));

        $this->add($mobile);

        $phone = new Text('phone');
        $this->add($phone);

        $email = new Text('email');
        $this->add($email);

        $this->add(new Select('office_id', offices::find(), array(
            'using' => array('id', 'name'),
            'useEmpty' => false
        )));

        $this->add(new Select('office_type', array(
            'E' => 'Ekok',
            'S' => 'Sarbojonin'
        )));

        $this->add(new Select('office_type_id', OfficeTypes::find(), array(
            'using' => array('id', 'name'),
            'useEmpty' => false,
            'required' => 'true',
            'onchange' => "showParent(this.value,'office_id')"
        )));

        $this->add(new Select('active', array(
            '1' => 'Yes',
            '0' => 'No'
        )));

        $note = new Text('note');
        $this->add($note);
    }

}