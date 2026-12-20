<?php
namespace Filic\Controllers;

use Phalcon\Mvc\View;
use Filic\Models\Subdistricts;
use Filic\Models\Districts;
use Filic\Models\Divisions;
use Filic\Models\Offices;
use Filic\Models\OfficeTypes;
use Filic\Models\Addresses;
use Filic\Models\Robot;
use Filic\Models\Employees;

/**
 * Display the "Office Information" page.
 */
class OfficeInformationController extends ControllerBase
{

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
    public function initialize()
    {
        $this->view->setTemplateBefore('public');

        $address= Addresses::find();
        $this->view->add = $address;
    }
    public function indexAction()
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
            $office[$off->id]['address1'] = $address[$off->address_id]['address1'];
            $office[$off->id]['address2'] = $address[$off->address_id]['address2'];
            $office[$off->id]['subdistrict'] = $address[$off->address_id]['subdistrict_name'];
            $office[$off->id]['district'] = $address[$off->address_id]['district_name'];
            $office[$off->id]['division'] = $address[$off->address_id]['division_name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        //echo "<pre>"; print_r($office);exit;

        //$office = offices::find();
        $this->view->office = $office;
        $this->view->type = $type;
        $address = addresses::find();
        $this->view->address = $address;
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
            $office[$off->id]['address1'] = $address[$off->address_id]['address1'];
            $office[$off->id]['address2'] = $address[$off->address_id]['address2'];
            $office[$off->id]['subdistrict'] = $address[$off->address_id]['subdistrict_name'];
            $office[$off->id]['district'] = $address[$off->address_id]['district_name'];
            $office[$off->id]['division'] = $address[$off->address_id]['division_name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        //echo "<pre>"; print_r($office);exit;

        //$office = offices::find();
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
            $office[$off->id]['address1'] = $address[$off->address_id]['address1'];
            $office[$off->id]['address2'] = $address[$off->address_id]['address2'];

            $office[$off->id]['sub_id'] = $address[$off->address_id]['sub_id'];
            $office[$off->id]['dis_id'] = $address[$off->address_id]['dis_id'];
            $office[$off->id]['div_id'] = $address[$off->address_id]['div_id'];

            $office[$off->id]['subdistrict'] = $address[$off->address_id]['subdistrict_name'];
            $office[$off->id]['district'] = $address[$off->address_id]['district_name'];
            $office[$off->id]['division'] = $address[$off->address_id]['division_name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
       // echo "<pre>"; print_r($office);exit;

        //$office = offices::find();
        $this->view->office = $office;
        $this->view->type = $type;

        $this->view->division = $division;
        $this->view->district = $district;
        $this->view->subdis = $subDistrict;

        $address = addresses::find();
        $this->view->address = $address;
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
            $office[$off->id]['address1'] = $address[$off->address_id]['address1'];
            $office[$off->id]['address2'] = $address[$off->address_id]['address2'];

            $office[$off->id]['sub_id'] = $address[$off->address_id]['sub_id'];
            $office[$off->id]['dis_id'] = $address[$off->address_id]['dis_id'];
            $office[$off->id]['div_id'] = $address[$off->address_id]['div_id'];

            $office[$off->id]['subdistrict'] = $address[$off->address_id]['subdistrict_name'];
            $office[$off->id]['district'] = $address[$off->address_id]['district_name'];
            $office[$off->id]['division'] = $address[$off->address_id]['division_name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        //echo "<pre>"; print_r($address);exit;

        $div = array();
        $dis = array();
        foreach ($address as $add){

            $div[$add['div_id']][] =$add;
        }

        $i = 0;
        $j = 0;
        $div = array();
        foreach($address as $add){
           $i != $add['div_id'];
            {
                $j != $add['dis_id'];
            }
            $i = $add['dis_id'];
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

    /* Get Incharge information*/
    public function getinchargeAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $empid = $this->request->getQuery("id", "string");

            var_dump($empid);exit;
            $tmp = array();
            if ($empid) {
                $tmp = Employees::find("office_id=" . $empid );
            }
            var_dump($tmp);
            foreach ($tmp as $t) {
                $childs[] = array('id' => $t->id, 'name' => $t->name, 'mobile' => $t->mobile);
            }

        }
        var_dump($childs);

        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent($childs);
        return $response;
    }

    public function locatorAction(){}

    public function location1Action(){
        //$this->view->disable();
        $address= Addresses::find();

        $xml = "";
        $xml .= "<markers>";
        foreach ($address as $add) {
            //$xml .= "<marker id=" .$add['id']. "name=" .$add['address1']. "address=" .$add['address2']. "lat=" .$add['lat']. "lng=" .$add['lng']. "/>";
            $xml .= '<marker id="' .$add->id. '" name="' .$add->address1. '" address="' .$add->address2. '" lat="' .$add->lat. '" lng="' .$add->lng. '"/>';
        }
        $xml .= "</markers>";
       //var_dump($xml);exit;
/*      $xml = '<markers>
<marker id="1" name="Head Office" address="1/28 Macleay Street, Elizabeth Bay, NSW" lat="23.730225" lng="90.419561" type="restaurant"/>
<marker id="2" name="Divisional Office" address="580 Darling Street, Rozelle, NSW" lat="23.730225" lng="90.429561" type="restaurant"/>
<marker id="3" name="Divisional Office" address="76 Wilford Street, Newtown, NSW" lat="-33.898113" lng="90.439561" type="bar"/>
<marker id="4" name="Divisional Office" address="Greenwood Plaza, 36 Blue St, North Sydney NSW" lat="23.740225" lng="90.409561" type="bar"/>
<marker id="5" name="Divisional Office" address="7A, 2 Huntley Street, Alexandria, NSW" lat="23.730225" lng="90.459561" type="bar"/>
<marker id="6" name="Dhaka Divisional Office" address="16 Foster Street, Surry Hills, NSW" lat="23.730225" lng="151.210449" type="bar"/>
<marker id="7" name="Dhaka Zonal Office" address="43 Macpherson Street, Bronte, NSW" lat="23.760225" lng="90.49561" type="restaurant"/>
<marker id="8" name="Rajshahi Zonal Office" address="60-64 Reservoir Street, Surry Hills, NSW" lat="23.770225" lng="90.409561" type="restaurant"/>
<marker id="9" name="Narsingdi Service Center" address="60 Riley Street, Darlinghurst, NSW" lat="23.730225" lng="90.489561" type="restaurant"/>
</markers>';*/

       // $this->view->xml = $xml;
        $this->response->setHeader('Content-Type', 'application/xml');
        $this->response->setContent($xml);
        //var_dump($this->response);exit;
        return $this->response;
    }

    public function mapAction(){
       $this->view->setRenderLevel(View::LEVEL_ACTION_VIEW);

        $this->view->partial('layouts/partial/location', [
                'add' => Addresses::find(array(
                        "conditions" => "div_id = 45"
                    ))
            ]
        );
//var_dump($this->view->partial);exit;
        $this->response->setHeader('Content-Type', 'application/xml');
        $this->response->setHeader('Content-Disposition', 'attachment; filename="map.xml"');
    }

    public function mapallAction(){
        $this->view->setRenderLevel(View::LEVEL_ACTION_VIEW);

        $this->view->partial('layouts/partial/location', [
                'add' => Addresses::find(array(
                        "conditions" => "div_id = 45"
                    ))
            ]
        );
//var_dump($this->view->partial);exit;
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
                $tmp = Employees::find("office_id=" . $officeId);
            }

            foreach ($tmp as $t) {
                $emps[] = array('id' => $t->id, 'name' => $t->name, 'mobile' => $t->mobile, 'email' => $t->email,
                    'office_type' => $t->office_type,'file_name' => $t->file_name,'extension' => $t->extension);
            }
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
            $image = $emp['file_name'].'.'.$emp['extension'];
            if($emp['office_type'] =='E'){
                $office_type = 'Ekok';
            }else{
                $office_type = 'Sarbojonin';
            }
            //var_dump($image);exit;
            $html .= "<tr>";
            $html .= "<td><div>".$emp['name']. "</div><span> In-charge: $office_type </span></td>";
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
}
