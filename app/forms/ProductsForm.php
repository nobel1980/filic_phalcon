<?php

namespace Filic\Forms;

use Phalcon\Forms\Form;
use Phalcon\Forms\Element\Text;
use Phalcon\Forms\Element\TextArea;
use Phalcon\Forms\Element\Hidden;
use Phalcon\Forms\Element\Select;
use Phalcon\Forms\Element\File;
use Phalcon\Validation\Validator\PresenceOf;
use Phalcon\Validation\Validator\Email;
use Phalcon\Validation\Validator\StringLength;


class ProductsForm extends Form
{

    public function initialize($entity = null, $options = null)
    {
        if (isset($options['edit']) && $options['edit']) {
            $id = new Hidden('id');
        } else {
            $id = new Text('id');
        }

        $this->add($id);


        $title = new Text('title', array(
            'placeholder' => 'name in English',
            'class' =>'input-xlarge'
        ));
        $this->add($title);

        $title_bd = new Text('title_bn', array(
            'placeholder' => 'Name in Bengali',
            'class' =>'input-xlarge'
        ));
        $this->add($title_bd);

        $table_en = new Text('table_en', array(
            'placeholder' => 'Table',
            'class' =>'input-xlarge'
        ));
        $this->add($table_en);

        $table_bn = new Text('table_bn', array(
            'placeholder' => 'পরিকল্',
            'class' =>'input-xlarge'
        ));
        $this->add($table_bn);

        $description = new TextArea('description', array(
            'placeholder' => 'Product introduction in English',
            'class' =>'input-xlarge'
        ));
        $this->add($description);

        $description_bd = new TextArea('description_bn', array(
            'placeholder' => 'Product introduction in Bengali',
            'class' =>'input-xlarge'
        ));
        $this->add($description_bd);

        $this->add(new Select('parent', array(
            '1' => 'Ekok',
            '2' => 'Sarbojonin',
            '3' => 'Group'
        )));

        $this->add(new Select('active', array(
            '1' => 'Active',
            '0' => 'Deactive'
        )));

        $ecname = new Text('ecname[]',[
            'class' =>'form-control'
        ]);
        $this->add($ecname);

        $ecdes = new TextArea('ecdes[]',[
            'class' =>'form-control'
        ]);
        $this->add($ecdes);

        $bcname = new Text('bcname[]',[
            'class' =>'form-control'
        ]);
        $this->add($bcname);

        $bcdes = new TextArea('bcdes[]',[
            'class' =>'form-control'
        ]);
        $this->add($bcdes);

        $ebname = new Text('ebname[]',[
            'class' =>'form-control'
        ]);
        $this->add($ebname);

        $ebdes = new TextArea('ebdes[]',[
            'class' =>'form-control'
        ]);
        $this->add($ebdes);

        $bbname = new Text('bbname[]',[
            'class' =>'form-control'
        ]);
        $this->add($bbname);

        $bbdes = new TextArea('bbdes[]',[
            'class' =>'form-control'
        ]);
        $this->add($bbdes);
    }

}