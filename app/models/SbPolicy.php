<?php
namespace Filic\Models;

use Phalcon\Mvc\Model;
use Phalcon\Mvc\Model\Validator\Uniqueness;

class SbPolicy extends Model
{
   /* public $SC_CODE;

    public $ENTRY;


    public $SUMREINS;


    public $ZMVALUE;

    public $AVPCODE;

    public $AVPNAME;

    public $AVPCOMM;

    public $POLOPT;*/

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
        $this->setConnectionService('dbSB');
        $this->setSchema('EKOK');
        $this->setSource("proposal");
    }
}