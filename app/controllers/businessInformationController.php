<?php
namespace Filic\Controllers;
use Filic\Models\Files;
use Filic\Models\Pages;
use Filic\Models\News;
/**
 * Display the "About" page.
 */
class businessInformationController extends ControllerBase
{

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
    public function initialize()
    {
        $this->view->setTemplateBefore('public');

        $news = news::find(array(
            "conditions" => "isActive = 1",
            "order" => "id DESC"
        ));
        $this->view->news = $news;
    }

    public function indexAction()
    {
        $business= Pages::findFirst('id=4');
        $this->view->business = $business;
    }

    public function businessAnalysisAction()
    {
        $business= Pages::findFirst('id=8');
        $this->view->business = $business;
    }

}
