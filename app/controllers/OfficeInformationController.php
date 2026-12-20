<?php
namespace Filic\Controllers;
use \DataTables\DataTable;
use Phalcon\Mvc\Model\Resultset\Simple as Resultset;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;
use Phalcon\Mvc\View;
use Filic\Models\Subdistricts;
use Filic\Models\Districts;
use Filic\Models\Divisions;
use Filic\Models\Offices;
use Filic\Models\OfficeTypes;
use Filic\Models\Addresses;
use Filic\Models\Robot;
use Filic\Models\Employees;
use Filic\Models\Designations;

/**
 * Display the "Office Information" page.
 */
class OfficeInformationController extends ControllerBase
{

    public function initialize()
    {
        $this->tag->setTitle("Fareast Islami Life");
        $this->view->setTemplateBefore('public');
    }
    public function indexAction()
    {
        $this->tag->prependTitle("Office Information - ");

        $this->persistent->conditions = null;

        foreach(OfficeTypes::find() as $ot)
        {
            $type[$ot->id]['id'] = $ot->id;
            $type[$ot->id]['name'] = $ot->name;
        }

        foreach(Subdistricts::find() as $sub)
        {
            $subDistrict[$sub->id]['id'] = $sub->id;
            $subDistrict[$sub->id]['name'] = $sub->name;
        }

        foreach(Districts::find() as $dis)
        {
            $district[$dis->id]['id'] = $dis->id;
            $district[$dis->id]['name'] = $dis->name;
        }

        foreach(Divisions::find() as $div)
        {
            $division[$div->id]['id'] = $div->id;
            $division[$div->id]['name'] = $div->name;
        }


        foreach(offices::find(array("order" => "parent_id ASC, name ASC")) as $off)
        {
            $office[$off->id]['id'] = $off->id;
            $office[$off->id]['name'] = $off->name;
            $office[$off->id]['offTypeId'] = $off->office_type_id;
            $office[$off->id]['phone'] = $off->phone;
            $office[$off->id]['phone2'] = $off->phone2;
            $office[$off->id]['email'] = $off->email;
            $office[$off->id]['officeType'] = $type[$off->office_type_id]['name'];
            $office[$off->id]['address1'] = $off->address1;
            $office[$off->id]['address2'] = $off->address2;

            $office[$off->id]['sub_id'] = $off->sub_id;
            $office[$off->id]['dis_id'] = $off->dis_id;
            $office[$off->id]['div_id'] = $off->div_id;

            $office[$off->id]['subdistrict'] = $subDistrict[$off->sub_id]['name'];
            $office[$off->id]['district'] = $district[$off->dis_id]['name'];
            $office[$off->id]['division'] = $division[$off->div_id]['name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        //echo "<pre>"; print_r($office);exit;

        //$office = offices::find();
        $this->view->office = $office;
        $this->view->type = $type;

        $this->view->division = $division;
        $this->view->district = $district;
        $this->view->subdis = $subDistrict;
    }

    public function countType($otid)
    {
        $tmp = array();
        if ($otid) {
            $tmp = Offices::find("office_type_id=" . $otid);
        }
        return count($tmp);
    }

    public function newAction()
    {
        $this->persistent->conditions = null;

        foreach(OfficeTypes::find() as $ot)
        {
            $type[$ot->id]['id'] = $ot->id;
            $type[$ot->id]['name'] = $ot->name;
        }

        foreach(Subdistricts::find() as $sub)
        {
            $subDistrict[$sub->id]['id'] = $sub->id;
            $subDistrict[$sub->id]['name'] = $sub->name;
        }

        foreach(Districts::find() as $dis)
        {
            $district[$dis->id]['id'] = $dis->id;
            $district[$dis->id]['name'] = $dis->name;
        }

        foreach(Divisions::find() as $div)
        {
            $division[$div->id]['id'] = $div->id;
            $division[$div->id]['name'] = $div->name;
        }


        foreach(Addresses::find() as $add)
        {
            $address[$add->id]['id'] = $add->id;
            $address[$add->id]['address1'] = $add->address1;
            $address[$add->id]['address2'] = $add->address2;
            $address[$add->id]['sub_id'] = $add->sub_id;
            $address[$add->id]['dis_id'] = $add->dis_id;
            $address[$add->id]['div_id'] = $add->div_id;

            $address[$add->id]['subdistrict_name'] = $subDistrict[$add->sub_id]['name'];
            $address[$add->id]['district_name'] = $district[$add->dis_id]['name'];
            $address[$add->id]['division_name'] = $division[$add->div_id]['name'];
        }

        foreach(offices::find() as $off)
        {
            $office[$off->id]['id'] = $off->id;
            $office[$off->id]['name'] = $off->name;
            $office[$off->id]['offTypeId'] = $off->office_type_id;
            $office[$off->id]['phone'] = $off->phone;
            $office[$off->id]['phone2'] = $off->phone2;
            $office[$off->id]['email'] = $off->email;
            $office[$off->id]['officeType'] = $type[$off->office_type_id]['name'];
            $office[$off->id]['address1'] = $off->address1;
            $office[$off->id]['address2'] = $off->address2;
            $office[$off->id]['subdistrict'] = $subDistrict[$add->sub_id]['name'];
            $office[$off->id]['district'] = $district[$add->dis_id]['name'];
            $office[$off->id]['division'] = $division[$add->div_id]['name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        //echo "<pre>"; print_r($office);exit;

        $this->view->office = $office;
        $this->view->type = $type;
        $address = addresses::find();
        $this->view->address = $address;
    }

    public function locationWiseAction()
    {
        $this->persistent->conditions = null;

        foreach(OfficeTypes::find() as $ot)
        {
            $type[$ot->id]['id'] = $ot->id;
            $type[$ot->id]['name'] = $ot->name;
        }

        foreach(Subdistricts::find() as $sub)
        {
            $subDistrict[$sub->id]['id'] = $sub->id;
            $subDistrict[$sub->id]['name'] = $sub->name;
        }

        foreach(Districts::find() as $dis)
        {
            $district[$dis->id]['id'] = $dis->id;
            $district[$dis->id]['name'] = $dis->name;
        }

        foreach(Divisions::find() as $div)
        {
            $division[$div->id]['id'] = $div->id;
            $division[$div->id]['name'] = $div->name;
        }


        foreach(offices::find(array("order" => "parent_id ASC, name ASC")) as $off)
        {
            $office[$off->id]['id'] = $off->id;
            $office[$off->id]['name'] = $off->name;
            $office[$off->id]['offTypeId'] = $off->office_type_id;
            $office[$off->id]['phone'] = $off->phone;
            $office[$off->id]['phone2'] = $off->phone2;
            $office[$off->id]['email'] = $off->email;
            $office[$off->id]['officeType'] = $type[$off->office_type_id]['name'];
            $office[$off->id]['address1'] = $off->address1;
            $office[$off->id]['address2'] = $off->address2;

            $office[$off->id]['sub_id'] = $off->sub_id;
            $office[$off->id]['dis_id'] = $off->dis_id;
            $office[$off->id]['div_id'] = $off->div_id;

            $office[$off->id]['subdistrict'] = $subDistrict[$off->sub_id]['name'];
            $office[$off->id]['district'] = $district[$off->dis_id]['name'];
            $office[$off->id]['division'] = $division[$off->div_id]['name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        //echo "<pre>"; print_r($division);exit;

        //$office = offices::find();
        $this->view->office = $office;
        $this->view->type = $type;

        $this->view->division = $division;
        $this->view->district = $district;
        $this->view->subdis = $subDistrict;

       // $address = addresses::find();
       //$this->view->address = $address;
    }

    public function areaWiseAction()
    {
        $this->persistent->conditions = null;

        foreach(OfficeTypes::find() as $ot)
        {
            $type[$ot->id]['id'] = $ot->id;
            $type[$ot->id]['name'] = $ot->name;
        }

        foreach(Subdistricts::find() as $sub)
        {
            $subDistrict[$sub->id]['id'] = $sub->id;
            $subDistrict[$sub->id]['name'] = $sub->name;
        }

        foreach(Districts::find() as $dis)
        {
            $district[$dis->id]['id'] = $dis->id;
            $district[$dis->id]['name'] = $dis->name;
        }

        foreach(Divisions::find() as $div)
        {
            $division[$div->id]['id'] = $div->id;
            $division[$div->id]['name'] = $div->name;
        }


        foreach(Addresses::find() as $add)
        {
            $address[$add->id]['id'] = $add->id;
            $address[$add->id]['address1'] = $add->address1;
            $address[$add->id]['address2'] = $add->address2;
            $address[$add->id]['sub_id'] = $add->sub_id;
            $address[$add->id]['dis_id'] = $add->dis_id;
            $address[$add->id]['div_id'] = $add->div_id;

            $address[$add->id]['subdistrict_name'] = $subDistrict[$add->sub_id]['name'];
            $address[$add->id]['district_name'] = $district[$add->dis_id]['name'];
            $address[$add->id]['division_name'] = $division[$add->div_id]['name'];
        }

        //echo "<pre>"; print_r($address);exit;

        foreach(offices::find() as $off)
        {
            $office[$off->id]['id'] = $off->id;
            $office[$off->id]['name'] = $off->name;
            $office[$off->id]['offTypeId'] = $off->office_type_id;
            $office[$off->id]['phone'] = $off->phone;
            $office[$off->id]['phone2'] = $off->phone2;
            $office[$off->id]['email'] = $off->email;
            $office[$off->id]['officeType'] = $type[$off->office_type_id]['name'];
            $office[$off->id]['address1'] = $off->address1;
            $office[$off->id]['address2'] = $off->address2;
            $office[$off->id]['subdistrict'] = $subDistrict[$add->sub_id]['name'];
            $office[$off->id]['district'] = $district[$add->dis_id]['name'];
            $office[$off->id]['division'] = $division[$add->div_id]['name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        //echo "<pre>"; print_r($address);exit;

        $div = array();
        $dis = array();
        foreach ($office as $off){

            $div[$off['div_id']][] =$off;
        }

        $i = 0;
        $j = 0;
        $div = array();
        foreach($office as $off){
           $i != $off['div_id'];
            {
                $j != $off['dis_id'];
            }
            $i = $off['dis_id'];
        }



        echo "<pre>"; print_r($div);exit;

        $divId = 20;
        $office = $this->get_office_information($divId);

        //echo "<pre>"; print_r($office);exit;
        $district = $this->get_district_information($divId);

        $this->view->districts = $district;
        $this->view->offices = $office;
        $this->view->divisions = $division;
    }

    public function getofficeAction()
    {
        $this->view->disable();

        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $divId = $this->request->getQuery("id", "string");

            if ($divId) {
                $office = $this->get_office_information($divId);
            }
        }

        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent(json_encode($office));
        return $response;
    }

    private function get_office_information($divId){
        $sql= "SELECT off.id, off.name, off.parent_id
               ,ads.address1, ads.address2, ads.sub_id, ads.dis_id, ads.div_id
               ,ds.name AS dis_name
               ,dv.name AS div_name
               ,sb.`name` AS sub_name
            FROM offices off
            INNER JOIN  addresses ads
                      ON off.address_id = ads.id
            INNER JOIN Subdistricts sb
                      ON ads.sub_id = sb.id
            INNER JOIN Districts ds
                      ON ads.dis_id = ds.id
            INNER JOIN Divisions dv
                      ON ads.div_id = dv.id
            WHERE dv.id = '$divId'";


        $result = Robot::findByRawSql($sql);
        $result = $result->toArray();

        return $result;
    }


    public function locatorAction(){}

    public function locationAction(){
    }

    public function mapAction(){
       $this->view->setRenderLevel(View::LEVEL_ACTION_VIEW);
        $office =  Offices::find(array(
            "conditions" => "office_type_id = 1"
        ));
        //$office = $office->toArray();
        $this->view->add = $office;
        //var_dump($this->view->add);exit;
        $this->response->setHeader('Content-Type', 'application/xml');
        $this->response->setHeader('Content-Disposition', 'attachment; filename="map.xml"');
    }

    public function map1Action(){
        $this->view->setRenderLevel(View::LEVEL_ACTION_VIEW);
        $office =  Offices::find(array(
            "conditions" => "office_type_id = 1"
        ));

        foreach(Subdistricts::find() as $sub)
        {
            $subDistrict[$sub->id]['id'] = $sub->id;
            $subDistrict[$sub->id]['name'] = $sub->name;
        }

        foreach(Districts::find() as $dis)
        {
            $district[$dis->id]['id'] = $dis->id;
            $district[$dis->id]['name'] = $dis->name;
        }

        foreach(Divisions::find() as $div)
        {
            $division[$div->id]['id'] = $div->id;
            $division[$div->id]['name'] = $div->name;
        }

        foreach($office as $off){
            $offices[] = array('id' => $off->id, 'name' => $off->name, 'address1' => $off->address1, 'address2' =>$off->address2,
                'email' =>$off->email,'type' => $off->office_type_id,'thana' => $subDistrict[$off->sub_id]['name'],
                'district' => $district[$off->dis_id]['name'], 'lat' => $off->lat, 'lng' =>$off->lng);
        }

        //var_dump($offices);exit;

        $this->view->add = $offices;
        //var_dump($this->view->add);exit;
        $this->response->setHeader('Content-Type', 'application/xml');
        $this->response->setHeader('Content-Disposition', 'attachment; filename="map.xml"');
    }

    public function getOfficeMapInfoAction(){
        $this->view->setRenderLevel(View::LEVEL_ACTION_VIEW);
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $officeId = $this->request->getQuery("id");

            $tmp = array();
            if ($officeId) {
                $off = Offices::findFirstById($officeId);
            }
        }

        foreach(Subdistricts::find() as $sub)
        {
            $subDistrict[$sub->id]['id'] = $sub->id;
            $subDistrict[$sub->id]['name'] = $sub->name;
        }

        foreach(Districts::find() as $dis)
        {
            $district[$dis->id]['id'] = $dis->id;
            $district[$dis->id]['name'] = $dis->name;
        }

        foreach(Divisions::find() as $div)
        {
            $division[$div->id]['id'] = $div->id;
            $division[$div->id]['name'] = $div->name;
        }

        $off[] = ['id' => $off->id, 'name' => $off->name, 'address1' => $off->address1, 'address2' =>$off->address2,
            'type' => $off->office_type_id,'thana' => $subDistrict[$off->sub_id]['name'],
            'district' => $district[$off->dis_id]['name'], 'lat' => $off->lat, 'lng' =>$off->lng ];
        //var_dump($off[]);exit;

        $this->view->add = $off;
        $this->response->setHeader('Content-Type', 'application/xml');
        $this->response->setHeader('Content-Disposition', 'attachment; filename="map.xml"');
    }

    private function get_district_information($divId){
        $sql= "SELECT DISTINCT ads.`dis_id`
               ,ds.name AS dis_name
            FROM offices off
            INNER JOIN  addresses ads
                      ON off.`address_id` = ads.`id`
            INNER JOIN Districts ds
                      ON ads.`dis_id` = ds.`id`
            WHERE ads.`div_id` = '$divId'";


        $result = Robot::findByRawSql($sql);
        $result = $result->toArray();

        return $result;
    }

    public function getOfficeInchargeInfoAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $officeId = $this->request->getQuery("id");

            $tmp = array();
            if ($officeId) {
                $office = Offices::findFirstById($officeId);
               // $tmp = Employees::find("office_id=" . $officeId);
                //$conditions = ['active'=>1];
                $tmp = Employees::find([
                        "conditions" => "active = 1 AND office_id=" . $officeId,
                        "order"=> "designation_id ASC, designation_code ASC",
                   ]);

            }

            foreach(Designations::find() as $deg)
            {
                $designation[$deg->id]['id'] = $deg->id;
                $designation[$deg->id]['name'] = $deg->name;
            }

            foreach ($tmp as $t) {
                //$designation = $designation[$t->designation_id]['name'];
                //var_dump( $tmp[$t->id]['designation'] );exit;
                //var_dump($designation);exit;
                $emps[] = array('id' => $t->id, 'name' => $t->name, 'designation' => $designation[$t->designation_id]['name'],'deg_code' =>$t->designation_code, 'mobile' => $t->mobile, 'email' => $t->email,
                    'office_type' => $t->office_type,'file_name' => $t->file_name,'extension' => $t->extension);
            }

            //var_dump($emps[]);exit;
        }


        $html = "";
        $table_head = " <div class='modal-header modal-header-success'>
                            <button type='button' class='close' data-dismiss='modal'>&times;</button>
                            <h4 class='modal-title'>".$office->name. "</h4>
                            <span></span>
                        </div>
                        <div class='modal-body'>
                            <table class='table table-bordred table-striped'>
                                <thead>
                                  <tr>
                                      <th>In-charge name</th>
                                      <th></th>
                                      <th>Contacts</th>
                                   </tr>
                                </thead>
                                 <tbody>";

        $table_foot = "<tbody></table></div>
            <div class='modal-footer'>
                <button type='button' class='btn btn-success' data-dismiss='modal'>Close</button>
            </div>";


        $html .= $table_head;

        $i = 0;
        foreach($emps as $emp){
            if (!isset($emp['extension']) || trim($emp['extension'])===''){
                $image = 'user.jpg';
            }else{$image = $emp['file_name'].'.'.$emp['extension'];}

            if($emp['office_type'] =='E'){
                $office_type = '<span class="badge badge-success"> Ekok </span>';
            }else{
                $office_type = '<span class="badge badge-info"> Sarbojonin </span>';
            }
            //var_dump($image);exit;
            $html .= "<tr>";
            $html .= "<td><div>".$emp['name']. "<br>Designation: ".$emp['designation']. "(Dev-" .$emp['deg_code']. ")<br> In-charge: $office_type </div></td>";
            $html .= "<td><img class='img-responsive' src='/filic_phalcon/files/OfficeIncharges/$image'></td>";
            $html .= "<td><i class='glyphicon glyphicon-phone'> ".$emp['mobile']. "<br><br><span><i class='glyphicon glyphicon-envelope'> ".$emp['email']. "</span></td>";
            $html .= "</tr>";
        }
        $i++;
        $html .= $table_foot;

        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent($html);
        return $response;
    }

    public function branchOfficeAction(){
        $this->tag->prependTitle("Branch Office - ");
        if ($this->request->isAjax()) {
            $builder = $this->modelsManager->createBuilder()
                ->columns('id, name, incharge, mobile, address')
                ->from('Filic\Models\OrgOffices');

            $dataTables = new DataTable();
            $dataTables->fromBuilder($builder)->sendResponse();
        }
    }
}
