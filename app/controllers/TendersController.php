<?php
namespace Filic\Controllers;
use Filic\Models\News;

class TendersController extends ControllerBase
{
  public function initialize()
    {
        $this->view->setTemplateBefore('public');
        $news = news::find();
        $this->view->news = $news;
    }
    public function indexAction()
    {
    }
    public function detailsAction()
    {
    }
}
