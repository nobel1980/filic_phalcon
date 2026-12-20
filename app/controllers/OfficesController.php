<?php
namespace Filic\Controllers;

use Phalcon\Tag;
use Phalcon\Mvc\View;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;
use Filic\Forms\OfficesForm;
use Filic\Models\Offices;
use Filic\Models\OfficeTypes;
use Filic\Models\Districts;
use Filic\Models\Subdistricts;
use \DataTables\DataTable;
use Phalcon\Mvc\Model\Resultset\Simple as Resultset;

/**
 * Display the terms and conditions page.
 */
class OfficesController extends ControllerBase
{

    public function initialize()
    {
        $this->view->setTemplateBefore('private');
    }

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
    public function indexAction()
    {
        $this->response->redirect("offices/find");
/*        $office= Offices::find('office_type_id = 1');
        $this->view->offices = $office;

        $service= Offices::find('office_type_id = 2');
        $this->view->services = $service;

        $zone = $this->get_zone_details();
        $this->view->zones = $zone;*/
    }

    public function createAction()
    {
        if ($this->request->isPost()) {

            $offices = new Offices();
            $offices->assign(array(
                'name' => $this->request->getPost('name'),
                'parent_id' => $this->request->getPost('parent_id'),
                'office_type_id' => $this->request->getPost('office_type_id'),
                'business_id' => $this->request->getPost('businessId'),
                'business_type' => $this->request->getPost('business'),
                'phone' => $this->request->getPost('phone'),
                'email' => $this->request->getPost('email'),
                'address1' => $this->request->getPost('address1'),
                'address2' => $this->request->getPost('address2'),
                'sub_id' => $this->request->getPost('sub_id'),
                'dis_id' => $this->request->getPost('dis_id'),
                'div_id' => $this->request->getPost('div_id'),
                'lat' => $this->request->getPost('lat'),
                'lng' => $this->request->getPost('lng')
            ));
            //var_dump($offices); exit;
            if (!$offices->save()) {
                $this->flash->error($offices->getMessages());
            } else {
                $this->flash->success("Office was created successfully");
                return $this->response->redirect("offices");
                //Tag::resetInput();
            }
        }
        $this->view->form = new OfficesForm(Null);
    }

    public function editAction($id)
    {
        $office = Offices::findFirstById($id);
        if (!$office) {
            $office->flash->error("Offices was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if ($this->request->isPost()) {

            $office->assign(array(
                'name' => $this->request->getPost('name'),
                'parent_id' => $this->request->getPost('parent_id'),
                'office_type_id' => $this->request->getPost('office_type_id'),
                'business_id' => $this->request->getPost('businessId'),
                'business_type' => $this->request->getPost('business'),
                'address_id' => $this->request->getPost('addressId'),
                'phone' => $this->request->getPost('phone'),
                'email' => $this->request->getPost('email'),
                'address1' => $this->request->getPost('address1'),
                'address2' => $this->request->getPost('address2'),
                'sub_id' => $this->request->getPost('sub_id'),
                'dis_id' => $this->request->getPost('dis_id'),
                'div_id' => $this->request->getPost('div_id'),
                'lat' => $this->request->getPost('lat'),
                'lng' => $this->request->getPost('lng')
            ));

            if (!$office->save()) {
                $this->flash->error($office->getMessages());
            }
            else {

                $this->flash->success("Office was updated successfully");
                return $this->response->redirect("offices");
               // Tag::resetInput();
            }
        }

        $this->view->office = $office;

        $this->view->form = new officesForm($office, array(
            'edit' => true
        ));
    }

    /**
     * Deletes a Profile
     *
     * @param int $id
     */
    public function deleteAction($id)
    {
        $office = Offices::findFirstById($id);
        if (!$office) {

            $this->flash->error("Office was not found");

            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if (!$office->delete()) {
            $this->flash->error($office->getMessages());
        } else {
            $this->flash->success("Office was deleted");
        }

        return $this->dispatcher->forward(array(
            'action' => 'index'
        ));
    }

    public function getParentOfficeAction()
    {
        $this->view->disable();
        $childs = array();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $officeTypeId = $this->request->getQuery("ld", "int");
            $officeTypeId =(int)$officeTypeId;
            $ParentId = $officeTypeId - 1;
            $officeType = OfficeTypes::findFirstById($ParentId);
            $tmp = array();
            if ($ParentId) {
                $tmp = Offices::find("office_type_id=" . $ParentId);
            }

            foreach ($tmp as $t) {

                //$childs[] = array('id' => $t->id, 'name' => $t->name ." " . $officeType->name);
                $childs[] = array('id' => $t->id, 'name' => $t->name);
            }
        }
                //var_dump($childs);
        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent(json_encode($childs));
        return $response;
    }

    public function getDistrictAction()
    {
        $this->view->disable();
        $childs = array();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $divId = $this->request->getQuery("ld", "int");
            $tmp = array();
            if ($divId) {
                $tmp = Districts::find("div_id=" . $divId);
            }

            foreach ($tmp as $t) {

                $childs[] = array('id' => $t->id, 'name' => $t->name);

            }
        }
                //var_dump($childs);
        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent(json_encode($childs));
        return $response;
    }

    public function getSubDistrictAction()
    {
        $this->view->disable();
        $childs = array();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $disId = $this->request->getQuery("ld", "int");
            $tmp = array();
            if ($disId) {
                $tmp = Subdistricts::find("dis_id=" . $disId);
            }

            foreach ($tmp as $t) {

                $childs[] = array('id' => $t->id, 'name' => $t->name);

            }
        }
        //        var_dump($childs);
        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent(json_encode($childs));
        return $response;
    }

    public function divisionServicesAction(){
        $this->persistent->conditions = null;

        foreach(OfficeTypes::find() as $ot)
        {
            $type[$ot->id]['id'] = $ot->id;
            $type[$ot->id]['name'] = $ot->name;
        }
        foreach(offices::find(array(
            "conditions" => ["office_type_id = 1","office_type_id = 2",]
        )) as $off)
        {
            $office[$off->id]['id'] = $off->id;
            $office[$off->id]['name'] = $off->name;
            $office[$off->id]['offTypeId'] = $off->office_type_id;
            $office[$off->id]['officeType'] = $type[$off->office_type_id]['name'];
            $office[$off->id]['countType'] = $this->countType($off->office_type_id);
        }
        echo "<pre>"; print_r($office);exit;

    }
    public function countType($otid)
    {
        $tmp = array();
        if ($otid) {
            $tmp = Offices::find("office_type_id=" . $otid);
        }
        return count($tmp);
    }

    private function get_zone_details()
    {
        //$zone= Offices::find();
        $zone = Offices::find(
            [
                "office_type_id" => "3",
                "order"=> "parent_id ASC"
            ]
        );
        return $zone;
    }

    public function findAction(){
        if ($this->request->isAjax()) {
            $off  = $this->modelsManager->createQuery("
            SELECT off.id, off.name, CONCAT (off.address1,',',  off.address2) AS address,
            thana.name AS thana, dist.name AS district
            FROM Filic\Models\offices off
            INNER JOIN  Filic\Models\subdistricts thana
                              ON  off.sub_id = thana.id
            INNER JOIN  Filic\Models\districts dist
                              ON  off.dis_id = dist.id
                            ORDER BY off.parent_id ASC
            ")
                ->execute();
            $dataTables = new DataTable();
            $dataTables->fromResultSet($off)->sendResponse();
        }
    }
}