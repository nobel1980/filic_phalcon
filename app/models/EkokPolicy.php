<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;
use Phalcon\Mvc\Model\Validator\Uniqueness;

class EkokPolicy extends Model
 {
    /**
     *
     * @var varchar2
     */
    public $POLICY_NO;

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
        $this->setConnectionService('dbEkok');
        $this->setSchema('POLICY');
        $this->setSource("proposal");
    }
}