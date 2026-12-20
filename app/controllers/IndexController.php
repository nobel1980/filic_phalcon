<?php
namespace Filic\Controllers;

use Filic\Models\News;
use Filic\Models\Banners;

/**
 * Display the default index page.
 */
class IndexController extends ControllerBase
{
    public function initialize()
    {
        $this->tag->setTitle("Fareast Islami Life Insurance Company Ltd");
    }

    public function indexAction()
    {
        $this->tag->prependTitle("Home - ");
        $this->view->setTemplateBefore('public');

        $news = news::find(array(
            "conditions" => "isActive = 1 AND isHome  = 1",
            "order" => "id DESC"
        ));
        $this->view->news = $news;

        $banners = Banners::find(array(
            "conditions" => "isActive = 1",
            "order" => "level ASC"
        ));
        $this->view->banners = $banners;
    }

    public function notFoundAction(){
        $this->tag->prependTitle("Not Found - ");
    }
}
