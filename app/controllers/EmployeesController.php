<?php
namespace Filic\Controllers;

use Phalcon\Tag;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;
use Filic\Forms\EmployeesForm;

use Filic\Models\Employees;
use Filic\Models\Offices;
use \DataTables\DataTable;
use Phalcon\Mvc\Model\Resultset\Simple as Resultset;

class EmployeesController extends ControllerBase
{

    public function initialize()
    {
        $this->view->setTemplateBefore('private');
    }

    public function indexAction()
    {
        //$numberPage = 1;
        $numberPage = ($this->request->has('page')) ? (int)$this->request->get('page') : 1;
        $employee = Employees::find(array(
            "conditions" => "active = 1"
        ));

        /*$employee= Employees::find(array(
            "order"=> "office_type ASC,designation_id ASC, designation_code ASC"));*/

        $paginator = new Paginator(array(
            "data" => $employee,
            "limit" => 20,
            "conditions" => "active = 1",
            "order" => ["office_type", "designation_code"],"designation_id",
            "page" => $numberPage
        ));

        $this->view->page = $paginator->getPaginate();
    }


    /**
     * Creates a Employee
     */
    public function createAction()
    {
        if ($this->request->isPost()) {

            $employee = new Employees();
            $employee->assign(array(
                'name' => $this->request->getPost('name', 'striptags'),
                'emp_id' => $this->request->getPost('emp_id', 'int'),
                'designation_id' => $this->request->getPost('designation_id'),
                'designation_code' => $this->request->getPost('designation_code', 'int'),
                'mobile' => $this->request->getPost('mobile','int'),
                'phone' => $this->request->getPost('phone'),
                'email' => $this->request->getPost('email','email'),
                'office_id' => $this->request->getPost('office_id'),
                'office_type' => $this->request->getPost('office_type'),
                'active' => 1,
                $office_id = $this->request->getPost('office_id'),
                $office_type = $this->request->getPost('office_type'),
                $empId = $employee->id
            ));

            //add image
            if ($this->request->hasFiles() == true) {
                $baseLocation = 'files/OfficeIncharges/';

                // Print the real file names and sizes
                foreach ($this->request->getUploadedFiles() as $file) {
                    $unique_filename = $this->get_random_filename();
                    $employee->size = $file->getSize();
                    $employee->original_name = $file->getName();
                    $employee->file_name = $unique_filename;
                    $employee->extension = $file->getExtension();
                }
                if (!$employee->save()) {
                    $this->flash->error($employee->getMessages());
                } else {
                    $file->moveTo($baseLocation . $unique_filename . "." . $file->getExtension());

                    $office = Offices::findFirstById($office_id);

                    if (!$office) {
                        $office->flash->error("Offices was not found");
                        return $this->dispatcher->forward(array(
                            'action' => 'index'
                        ));
                    }

                    if ($this->request->isPost()) {
                        //var_dump($office_id);exit;
                            if ($office_type =='E'){
                                $office->assign(array(
                                    'incharge_ekok' => $empId
                                    //'incharge_sb' => '2',
                                    //'lng' => '3'
                                ));

                            }elseif($office_type =='S'){
                                $office->assign(array(
                                    'incharge_sb' => $empId
                                ));
                            }
                    }

                    $this->flash->success("Office Incharge was created successfully");
                    return $this->response->redirect("employees");
                }
            }
        }

        $this->view->form = new EmployeesForm(Null);
    }

    /**
     * Saves the incharge from the 'edit' action
     */
    public function editAction($id)
    {
        $employee = Employees::findFirstById($id);
        if (!$employee) {
            $this->flash->error("Employee was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if ($this->request->isPost()) {

            $employee->assign(array(
                'name' => $this->request->getPost('name', 'striptags'),
                'emp_id' => $this->request->getPost('emp_id', 'int'),
                'designation_id' => $this->request->getPost('designation_id'),
                'designation_code' => $this->request->getPost('designation_code', 'int'),
                'mobile' => $this->request->getPost('mobile'),
                'phone' => $this->request->getPost('phone'),
                'email' => $this->request->getPost('email'),
                'office_id' => $this->request->getPost('office_id'),
                'office_type' => $this->request->getPost('office_type'),
                'note' => $this->request->getPost('note'),
                'active' => $this->request->getPost('active'),
                $office_id = $this->request->getPost('office_id'),
                $office_type = $this->request->getPost('office_type'),
                $empId = $employee->id

            ));
//var_dump($employee);exit;


            $tmpfile =  $employee->file_name;
            $tmpext =  $employee->extension;

            if ($this->request->hasFiles(true)) {
                $baseLocation = 'files/OfficeIncharges/';
                $dumpLocation = 'files/Dump/';

                // Print the real file names and sizes
                foreach ($this->request->getUploadedFiles() as $file) {
                    $unique_filename = $this->get_random_filename();
                    $employee->size = $file->getSize();
                    $employee->original_name = $file->getName();
                    $employee->file_name = $unique_filename;
                    $employee->extension = $file->getExtension();
                }

                if (!$employee->save()) {
                    $this->flash->error($employee->getMessages());
                } else {
                    rename("$baseLocation$tmpfile.$tmpext", "$dumpLocation$tmpfile.$tmpext");
                    $file->moveTo($baseLocation . $unique_filename . "." . $file->getExtension());
                }
            }else{
                if (!$employee->save()) {
                    $this->flash->error($employee->getMessages());
                } else {
                    $this->flash->success("Employees profile  was update successfully");
                    return $this->response->redirect("employees");
                }
            }
        }

        $this->view->employee = $employee;
        $this->view->form = new EmployeesForm($employee, array(
            'edit' => true
        ));
    }

    /**
     * Deletes a Encharge
     *
     * @param int $id
     */
    public function deleteAction($id)
    {
        $employee = Employees::findFirstById($id);
        if (!$employee) {
            $this->flash->error("Employee was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if (!$employee->delete()) {
            $this->flash->error($employee->getMessages());
        } else {
            $this->flash->success("Employee was deleted");
        }

        return $this->dispatcher->forward(array(
            'action' => 'index'
        ));
    }

    public function searchAction(){
        $this->view->form = new EmployeesForm();
    }

    public function showAction(){
    }

    public function get_dataAction(){
        if ($this->request->isAjax()) {
            //$emps  = $this->modelsManager->createQuery("SELECT * FROM Filic\Models\Employees")
            //   ->execute();
            //$dataTables = new DataTable();
            //$dataTables->fromResultSet($emps)->sendResponse();
            $emps = Employees::find();

            $result = $this->datatable->getResult($emps);
            $this->response->setJsonContent($result);
            return $this->response;
        }
    }

    public function findAction(){
        if ($this->request->isAjax()) {
            $emps  = $this->modelsManager->createQuery("
            SELECT emp.id, emp.name, emp.designation_id, emp.designation_code, emp.mobile, emp.office_type, emp.office_id,
                  off.name AS office, CONCAT (deg.name,'-',emp.designation_code) AS designation,emp.emp_id, emp.active
                  FROM Filic\Models\Employees emp
                  INNER JOIN  Filic\Models\Offices off
                  ON  emp.office_id = off.id
                  INNER JOIN Filic\Models\Designations  deg
                  ON emp.designation_id = deg.id
                            ORDER BY off.office_type_id ASC
            ")
               ->execute();
            $dataTables = new DataTable();
            $dataTables->fromResultSet($emps)->sendResponse();
        }
    }

    public function get_random_filename()
    {
        $length = 20;
        $key = '';
        $keys = array_merge(range(0, 9), range('a', 'z'));

        for ($i = 0; $i < $length; $i++) {
            $key .= $keys[array_rand($keys)];
        }

        return $key;
    }
}
