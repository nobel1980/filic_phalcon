<?php
namespace Filic\Controllers;

use Filic\Models\News;

/**
 * Display the default index page.
 */
class ClaimSettlementController extends ControllerBase
{

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
    public function initialize()
    {
        $this->tag->setTitle("Fareast Islami Life");

        $this->view->setTemplateBefore('public');
        $news = news::find(array(
            "conditions" => "isActive = 1",
            "order" => "id DESC"
        ));
        $this->view->news = $news;
    }

    public function indexAction()
    {
        $this->tag->prependTitle("Claim Information - ");
    }

    public function rulesAction()
    {
    }

    public function claimInformationAction()
    {
        $this->tag->prependTitle("Claim News - ");
    }
}
