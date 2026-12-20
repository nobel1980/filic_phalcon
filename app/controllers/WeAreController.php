<?php
namespace Filic\Controllers;
use Filic\Models\Managements;
use Phalcon\Tag;
use Phalcon\Mvc\Model\Criteria;
use Filic\Models\Directors;
use Filic\Models\Incharges;
use Filic\Models\Pages;
use Filic\Models\News;

/**
 * Display the "About" page.
 */
class WeAreController extends ControllerBase
{

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
    public function initialize()
    {
        $this->view->setTemplateBefore('public');
        $this->tag->setTitle("Fareast Islami Life");

        $news = news::find(array(
            "conditions" => "isActive = 1 AND isHome  = 1",
            "order" => "id DESC"
        ));
        $this->view->news = $news;
    }
    public function indexAction()
    {

    }

    public function directorsAction()
    {
        $this->tag->prependTitle("Board of Directors - ");
        $director = Directors::find(array(
            "conditions" => "isActive = 1",
            "order" => "level ASC"
        ));
        $this->view->director = $director;
    }

    public function corporateChronicleAction()
    {
        $this->tag->prependTitle("Corporate Chronicle - ");
    }

    public function managementCommitteeAction()
    {
        $this->tag->prependTitle("Management Committee - ");
        $management = Managements::find(array(
            "conditions" => "active = 1",
            "order" => "level ASC"
        ));
        $this->view->managers = $management;
    }

    public function corporateInformationAction()
    {
        $this->tag->prependTitle("Corporate Information - ");
    }

    public function allCommitteeAction()
    {
        $this->tag->prependTitle("Committee - ");
    }

    public function departmentInchargeAction()
    {
        $this->tag->prependTitle("Department Incharge - ");
        $incharge = Incharges::find(array(
            "conditions" => "active = 1",
            "order" => "level ASC"
        ));
        $this->view->incharge = $incharge;
    }

    public function chairmanMessageAction()
    {
        $this->tag->prependTitle("Chairman Message - ");
        $chairman= Pages::findFirst('id=1');
        $this->view->chairman = $chairman;
    }

    public function ceoMessageAction()
    {
        $this->tag->prependTitle("CEO Message - ");
        $ceomsg= Pages::findFirst('id=2');
        $this->view->ceomsg = $ceomsg;
    }

    public function profileAction($id)
    {
        $director = Directors::findFirstById($id);

/*        $director = Directors::findFirstById(
            [
                "conditions" => "isActive = 1"
            ]
        );*/
        $this->view->profile = $director;
    }

    public function getprofileAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
             $profileid = $this->request->getQuery("id");
             $director= Directors::findFirstById($profileid);

        }
        $name = $director->name;
        $designation = $director->designation;
        $file_name = $director->file_name;
        $extension = $director->extension;
        $profile = $director->profile;

        $html = "<div class='modal-header modal-header-success'>
                <button type='button' class='close' data-dismiss='modal'>&times;</button>
                <h4 class='modal-title'>".$name. ", " .$designation."</h4>
                <span></span>
            </div>
            <div class='modal-body director'>
                <div class='thumbnail'>
                 <img class='img-responsive' src='/filic_phalcon/files/Directors/$file_name.$extension'
                    alt='$name'>
                </div>"
            .$profile.
            "</div>
            <div class='modal-footer'>
                <button type='button' class='btn btn-success' data-dismiss='modal'>Close</button>
            </div>";

        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent($html);
        return $response;
    }
}
