<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;
use Phalcon\Mvc\Model\Validator\Uniqueness;

class EkokFdps extends Model
 {
    /**
     *
     * @var varchar2
     */
    public $FDPS_NO;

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
        $this->setSchema('FDPS');
        $this->setSource("proposal");
    }
}