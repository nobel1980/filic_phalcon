<?php

namespace Filic\Forms;

use Phalcon\Forms\Form;
use Phalcon\Forms\Element\Text;
use Phalcon\Forms\Element\TextArea;
use Phalcon\Forms\Element\Date;
use Phalcon\Forms\Element\Hidden;
use Phalcon\Forms\Element\Check;
use Phalcon\Forms\Element\File;
use Phalcon\Validation\Validator\PresenceOf;
use Phalcon\Validation\Validator\StringLength;


class ShareFilesForm extends Form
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
            'placeholder' => 'title',
            'class' => 'input-xxlarge'
        ));
        $this->add($title);

        $active = new Check('isActive',array('value'  => 1));
        $this->add($active);

        $home = new Check('isHome',array('value'  => 1));
        $this->add($home);

        $post_date = new Date('post_date', array('class' => 'form-control'));
        $this->add($post_date);
    }

}