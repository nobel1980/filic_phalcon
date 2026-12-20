<?php
namespace Filic\Controllers;

use Phalcon\Mvc\Model\Criteria;
use Filic\Models\EkokPolicy;
use Filic\Models\EkokFdps;
use Filic\Models\SbPolicy;
use Filic\Models\SbFdps;
use Filic\Models\users;
use Filic\Models\Robot;
/**
 * Display the default Dashboard  page.
 */
class DashboardController extends ControllerBase
{

    public function initialize()
    {
        $this->view->setTemplateBefore('private');
    }

    public function indexAction(){
        $id = '0450009431';
        $ekokPolicy = EkokPolicy::findFirstByPOLICY_NO($id);    //Ekok Policy
        //$policies = EkokPolicy::find("POLICY_NO = '0903000059'");
        if ($ekokPolicy === false){
            $ekokFdps = EkokFdps::findFirstByFDPS_NO($id);      // Ekok FDPS

            if($ekokFdps === false){
                $SbPolicy = SbPolicy::findFirstByPOLICY_NO($id);  //SB Ekok
                if($SbPolicy === false){
                    $sbFdps = SbFdps::findFirstByPOLICY($id);
                    if($sbFdps === false){
                        echo"Policy number '", $id , "' not found.";
                    }
                }
            }
        }

       //var_dump($sbFdps);
        //print_r(count($sbFdps));
        //exit();
        $this->view->ekokpolicy = $ekokPolicy;
        $this->view->ekokfdps = $ekokFdps;
        $this->view->sbpolicy = $SbPolicy;
        $this->view->sbfdps = $sbFdps;
        $this->view->pick("dashboard/index");
    }
}
