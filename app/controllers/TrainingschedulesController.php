<?php
namespace Filic\Controllers;

use Phalcon\Tag;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;
use Filic\Forms\TrainingSchedulesForm;
use Filic\Models\TrainingSchedules;



/**
 * Filic\Controllers\TrainingSchedulesController
 * CRUD to manage schedules
 */
class TrainingSchedulesController extends ControllerBase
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
        $schedules = TrainingSchedules::find(array(
            "order" => "id DESC"
        ));

        $paginator = new Paginator(array(
            "data" => $schedules,
            "limit" => 10,
            "page" => $numberPage
        ));

        $this->view->page = $paginator->getPaginate();
    }


    /**
     * Creates a Training Schedule
     */
    public function createAction()
    {
        $this->view->form = new TrainingSchedulesForm(Null);

        if ($this->request->isPost()) {
            $schedules = new TrainingSchedules();
            $schedules->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'description' => $this->request->getPost('description'),
                'training_date' => $this->request->getPost('training_date'),
                'isActive' => $this->request->getPost('isActive')
            ));
//var_dump($schedules);exit;
            if (!$schedules->save()) {
                $this->flash->error($schedules->getMessages());
            } else {
                $this->flash->success("Training Schedules was created successfully");
                return $this->response->redirect("trainingSchedules/index");
            }
        }
        $this->view->form = new TrainingSchedulesForm(null);
    }

    /**
     * Saves the Training schedules from the 'edit' action
     */
    public function editAction($id)
    {
        $schedules = TrainingSchedules::findFirstById($id);

        if (!$schedules) {
            $this->flash->error("Training Schedules was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if ($this->request->isPost()) {

            $schedules->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'description' => $this->request->getPost('description'),
                'training_date' => $this->request->getPost('training_date'),
                'isActive' => $this->request->getPost('isActive')
            ));

            if (!$schedules->save()) {
                $this->flash->error($schedules->getMessages());
            }
            else {

                $this->flash->success("Training Schedules was update successfully");
                return $this->response->redirect("trainingSchedules");
            }
        }

        $this->view->trainingSchedules = $schedules;

        $this->view->form = new TrainingSchedulesForm($schedules, array(
            'edit' => true
        ));
    }

    /**
     * Deletes a Training Schedules
     *
     * @param int $id
     */
    public function deleteAction($id)
    {
        $schedules = News::findFirstById($id);
        if (!$schedules) {
            $this->flash->error("Training Schedules was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if (!$schedules->delete()) {
            $this->flash->error($schedules->getMessages());
        } else {
            $this->flash->success("Training Schedules was deleted");
        }

        return $this->dispatcher->forward(array(
            'action' => 'index'
        ));
    }
}
