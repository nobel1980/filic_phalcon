<?php
namespace Filic\Controllers;

use Phalcon\Tag;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;
use Filic\Forms\InchargesForm;
use Filic\Models\Incharges;



/**
 * Filic\Controllers\InchargesController
 * CRUD to manage Incharges
 */
class InchargesController extends ControllerBase
{

    public function initialize()
    {
        $this->view->setTemplateBefore('private');
    }

    /**
     * Default action, shows the index form
     */
    public function indexAction()
    {
        //$numberPage = 1;
        $numberPage = ($this->request->has('page')) ? (int)$this->request->get('page') : 1;
        $incharge = Incharges::find(array(
            "order" => "level ASC, active "
        ));

        $paginator = new Paginator(array(
            "data" => $incharge,
            "limit" => 10,
            "page" => $numberPage
        ));

        $this->view->page = $paginator->getPaginate();
    }


    /**
     * Creates a Incharge
     */
    public function createAction()
    {
        $incharges = Incharges::find(
            [
                "conditions" => "active = 1"
            ]
        );
        $total= count($incharges);
        $level = $total + 1;
        if ($this->request->isPost()) {

            $incharge = new Incharges();
            $incharge->assign(array(
                'name' => $this->request->getPost('name', 'striptags'),
                'designation' => $this->request->getPost('designation'),
                'title' => $this->request->getPost('title'),
                'mobile' => $this->request->getPost('mobile'),
                'phone' => $this->request->getPost('phone'),
                'active' => $this->request->getPost('active'),
                'level' => $level
            ));

            //add image
            if ($this->request->hasFiles() == true) {
                $baseLocation = 'files/Incharges/';


                // Print the real file names and sizes
                foreach ($this->request->getUploadedFiles() as $file) {
                    $unique_filename = $this->get_random_filename();
                    $incharge->size = $file->getSize();
                    $incharge->original_name = $file->getName();
                    $incharge->file_name = $unique_filename;
                    $incharge->extension = $file->getExtension();
                }

                if (!$incharge->save()) {
                    $this->flash->error($incharge->getMessages());
                } else {
                    $file->moveTo($baseLocation . $unique_filename . "." . $file->getExtension());

                    $this->flash->success("Incharge profile was created successfully");
                    return $this->response->redirect("incharges");
                }
            }
        }

        $this->view->form = new InchargesForm(Null);
    }

    /**
     * Saves the incharge from the 'edit' action
     */
    public function editAction($id)
    {
        $incharge = Incharges::findFirstById($id);
        if (!$incharge) {
            $this->flash->error("Incharge was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if ($this->request->isPost()) {

            $incharge->assign(array(
                'name' => $this->request->getPost('name', 'striptags'),
                'designation' => $this->request->getPost('designation'),
                'active' => $this->request->getPost('active')
            ));

            $tempfile =  $incharge->file_name;
            $tempext =  $incharge->extension;
            //add image
            if ($this->request->hasFiles(true) == true) {
                $baseLocation = 'files/Incharges/';
                $dumpLocation = 'files/Dump/';
                // Print the real file names and sizes
                foreach ($this->request->getUploadedFiles() as $file) {
                    $unique_filename = $this->get_random_filename();
                    $incharge->size = $file->getSize();
                    $incharge->original_name = $file->getName();
                    $incharge->file_name = $unique_filename;
                    $incharge->extension = $file->getExtension();
                }

                if (!$incharge->save()) {
                    $this->flash->error($incharge->getMessages());
                } else {
                    rename("$baseLocation$tempfile.$tempext", "$dumpLocation$tempfile.$tempext");
                    $file->moveTo($baseLocation . $unique_filename . "." . $file->getExtension());

                    $this->flash->success("Incharge profile was update successfully");
                    return $this->response->redirect("incharges");
                }
            }else{
                if (!$incharge->save()) {
                    $this->flash->error($incharge->getMessages());
                } else {
                    $this->flash->success("Incharges  was update successfully");
                    return $this->response->redirect("incharges");
                }
            }
        }

        $this->view->incharge = $incharge;

        $this->view->form = new InchargesForm($incharge, array(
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
        $incharge = Incharges::findFirstById($id);
        if (!$incharge) {
            $this->flash->error("Incharge was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if (!$incharge->delete()) {
            $this->flash->error($incharge->getMessages());
        } else {
            $this->flash->success("Incharge was deleted");
        }

        return $this->dispatcher->forward(array(
            'action' => 'index'
        ));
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

    public function sortAction()
    {
        $incharge = Incharges::find(array(
            "conditions" => "active = 1",
            "order" => "level ASC"
        ));
        $this->view->incharge = $incharge;
    }

    public function sortUpdateAction()
    {
        $i = 0;
        foreach ($this->request->getPost('level') as $key => $id) {
            $incharge= Incharges::findFirstById($id);
            $incharge->level = $key;

            if (!$incharge->save()) {
                $this->flash->error($incharge->getMessages());
            } else {
                $this->flash->success("Incharge was updated successfully");
            }
            $i++;
        }
    }
}
