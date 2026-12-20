<?php
namespace Filic\Controllers;

use Filic\Models\News;
use Filic\Models\Hospitals;
/**
 * Display all "Site" pages.
 */
class ServicesController extends ControllerBase
{
    public function initialize()
    {
        $this->tag->setTitle("Fareast Islami Life");
        $this->view->setTemplateBefore('public');

        $news = news::find([
            "conditions" => "isActive = 1 AND isHome  = 1",
            "order" => "id DESC"
        ]);
        $this->view->news = $news;
    }

    public function indexAction()
    {
    }
    public function transferAction()
    {
        $this->tag->prependTitle("Policy Transfer - ");
    }
    public function surrenderMaturityAction()
    {
        $this->tag->prependTitle("Surrender & Maturity - ");
    }
    public function hospitalsAction()
    {
        $this->tag->prependTitle("Network hospitals - ");

        $hospitals = hospitals::find(array(
            "order" => "id ASC"
        ));
        $this->view->hospitals = $hospitals;
    }
    public function sampleDeedAction()
    {
    }
}
