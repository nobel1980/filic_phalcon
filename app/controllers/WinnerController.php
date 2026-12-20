<?php
namespace Filic\Controllers;
use Filic\Models\Pages;
use Filic\Models\News;

/**
 * Display the "About" page.
 */
class winnerController extends ControllerBase
{

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
    public function initialize()
    {
        $this->tag->setTitle("Fareast Islami Life");

        $this->view->setTemplateBefore('public');

        $news = news::find(array(
            "conditions" => "isActive = 1 AND isHome  = 1",
            "order" => "id DESC"
        ));
        $this->view->news = $news;
    }
    public function indexAction()
    {
/*        $hajj= Pages::findFirst('id=6');
        $this->view->hajj = $hajj;*/
    }

    public function HajjAction()
    {
    }

    public function awardedAction()
    {
        $hajj= Pages::findFirst('id=6');
        $this->view->hajj = $hajj;
    }

    public function detailsAction($id)
    {
        $wid = $id;
       if($wid == 1){
           $hajj= Pages::findFirst('id=6');
           $this->view->hajj = $hajj;
           $this->view->wid = $wid;
       }elseif($wid == 2){
           $this->view->wid = $wid;
       }elseif($wid == 3){
           $this->view->wid = $wid;
       }elseif($wid == 4){
           $this->view->wid = $wid;
       }elseif($wid == 5){
           $this->view->wid = $wid;
       }elseif($wid == 6){
           $this->view->wid = $wid;
       }
    }

    public function commingSoonAction()
    {
    }
}
