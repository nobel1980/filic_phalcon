<?php
namespace Filic\Controllers;
use \Curl\Curl;
use Phalcon\Http\Request;
use Filic\Models\News;
use Filic\Models\Plans;
use Filic\Models\planPremiums;
use Filic\Models\PlanTerms;
use Filic\Models\EkokPolicy;
use Filic\Models\EkokFdps;
use Filic\Models\SbPolicy;
use Filic\Models\SbFdps;


/**
 * Display the "About" page.
 */
class digitalServicesController extends ControllerBase
{

    public function initialize()
    {
        $this->tag->setTitle("Fareast Islami Life");

        $this->view->setTemplateBefore('public');

        $news = news::find();
        $this->view->news = $news;
    }

    public function statementAction(){
       /* $this->view->disable();

       // var_dump($id);exit;
        $ip= $this->request->getClientAddress();
        $id = '0903000059';
        $Policy = EkokPolicy::findFirstByPOLICY_NO($id);    //Ekok Policy
        //$policies = EkokPolicy::find("POLICY_NO = '0903000059'");
        $type= 1;
        if ($Policy === false){
            $Policy = EkokFdps::findFirstByFDPS_NO($id);      // Ekok FDPS
            $type = 2;
            if($Policy === false){
                $Policy = SbPolicy::findFirstByPOLICY_NO($id);  //SB Ekok
                $type = 3;
                if($Policy === false){
                    $sbFdps = SbFdps::findFirstByPOLICY($id);
                    $type = 4;
                    if($sbFdps === false){
                        $type = 0;
                        echo"Policy number '", $id , "' not found.";
                    }
                }
            }
        }
        $this->response->setContentType('application/json', 'UTF-8');
        $this->response->setJsonContent(array('ip' => $ip, 'id'=>$id, 'type' => $type,'policy' => $Policy));
        $this->response->sendHeaders();
        return $this->response;*/
    }
    public function indexAction()
    {
/*        $response = $this->response;
        $response->setHeader('Access-Control-Allow-Origin', '*');
        $response->setHeader('Access-Control-Allow-Headers', 'X-Requested-With');
        $response->sendHeaders();*/

        //$this->view->disable();
  /*      if ($this->request->isPost()) {
            $id = $this->request->getQuery("policyno", "string");

            var_dump($id);exit;
        }*/

    }

    public function testAction(){

    }

    public function epaymentAction()
    {
        $this->tag->prependTitle("Online Payment - ");
    }

    public function smsAction()
    {
        $this->tag->prependTitle("SMS - ");
    }

    public function activitiesAction()
    {
    }

    public function policyAction()
    {
        $this->response->setHeader("Access-Control-Allow-Origin", "http://172.31.99.51/filic_api/statement");

        $curl = new Curl();
        $curl->get('https://www.example.com/');

        if ($curl->error) {
            echo 'Error: ' . $curl->errorCode . ': ' . $curl->errorMessage . "\n";
        } else {
            echo 'Response:' . "\n";
            var_dump($curl->response);
        }
    }

    public function print_statement1Action()
    {
        $this->view->disable();

        $html = $this->view->getRender('digitalServices', 'index');

        $pdf =  new \mpdf();
        $pdf->WriteHTML($html, 2);
        $br = rand(0, 100000);
        $ispis = "Pobjeda Rudet-Izvjestaj-".$br;

        $pdf->Output($ispis, "I");
    }
    public function print_statementAction()
    {
        $content = $this->request->getPost('content');
        var_dump($content);exit;

        $this->response->setContentType("text/plain", "UTF-8");
        $this->view->disable();
        //$html = '<bookmark content="Policy Statement" /><div>Section 1 text</div>';
        $html = $content;
        $mpdf = new \mpdf();
        $mpdf->WriteHTML($html);
        //$mpdf->WriteHTML('Hello World', 2);
        $mpdf->Output();
    }

    public function calculatorAction()
    {
        //$plans = plans::find();
        //$this->view->plans = $plans;
    }

    public function premiumCalculatorAction()
    {
       $plans = plans::find();
        $this->view->plans = $plans;
    }

    public function getPremiumAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $plan = $this->request->getPost('plan');
            $age = $this->request->getPost('age');
            $term = $this->request->getPost('term');
            $mode = $this->request->getPost('mode');
            $assure = $this->request->getPost('assure');

            $premium = planPremiums::query()
                ->where("plan_id = $plan")
                ->andWhere("age = $age")
                ->andWhere("term = $term")
                ->execute();
        }
        //var_dump($premium);exit;
        $this->response->setContentType('application/json', 'UTF-8');
        $this->response->setJsonContent(json_encode($premium));
        $this->response->setJsonContent(array('plan' => $premium, 'mode' => $mode, 'assure' => $assure ));
        //var_dump($this->response);exit;
        return $this->response;
    }

    public function getAgeAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $PlanId = $this->request->getQuery("ld", "int");
            if ($PlanId) {
                $t = Plans::findFirstById($PlanId);
            }
            $term_list = explode(",", $t->terms);
            $mode_list = explode(",", $t->mode);
        }
        $this->response->setContentType('application/json', 'UTF-8');
        $this->response->setJsonContent(json_encode($t));
        $this->response->setJsonContent(array('plan' => $t,'term' => $term_list, 'mode' => $mode_list));
        return $this->response;
    }

    public function getPolicytermAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $plan = $this->request->getPost('plan');
            $age = $this->request->getPost('age');

            $t = PlanTerms::query()
                ->where("plan_id = $plan")
                ->andWhere("age_max >= $age")
                ->execute();

            $term_list = explode(",", $t->term);

            //var_dump($term_list);exit;
        }
        $this->response->setContentType('application/json', 'UTF-8');
        //$this->response->setJsonContent(json_encode($term_list));
        $this->response->setJsonContent(array('term' => $term_list));
        return $this->response;
    }
}
