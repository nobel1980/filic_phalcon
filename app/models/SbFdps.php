<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;
use Phalcon\Mvc\Model\Validator\Uniqueness;

class SbFdps extends Model
 {
    /**
     *
     * @var varchar2
     */
    public $POLICY;

    /**
     *
     * @var string
     */
    public $PROPOSER;

    /**
     *
     * @var string
     */
    public $AGE;

    /**
     *
     * @var string
     */
    public $SEX;


    public function initialize()
    {
        $this->setConnectionService('dbSB');
        $this->setSchema('POLICY');
        $this->setSource("policy");
    }
}