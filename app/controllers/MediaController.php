<?php
namespace Filic\Controllers;

use Filic\Models\News;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;

/**
 * Display the "media" page.
 */
class mediaController extends ControllerBase
{

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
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
        $this->tag->prependTitle("Media & News - ");

        $numberPage = ($this->request->has('page')) ? (int)$this->request->get('page') : 1;
        $news = news::find(array(
            "conditions" => "isActive = 1",
            "order" => "id DESC"
        ));

        $paginator = new Paginator(array(
            "data" => $news,
            "limit" => 4,
            "page" => $numberPage
        ));

        $this->view->page = $paginator->getPaginate();
    }

    public function detailsAction($id)
    {
        $news = news::findFirstById($id);
        $this->view->media = $news;
    }

    public function formDownloadAction()
    {
    }
    public function lifeBartaAction()
    {
    }
    public function lifeBartaDownloadAction()
    {
        $this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_NO_RENDER);
        header("Cache-Control: must-revalidate, post-check=0, pre-check=0");
        header('Content-Description: File Transfer');
        header('Content-type: ' . 'pdf');
        header('Content-Disposition: attachment; filename="Life-Bartha-2016"');
        readfile('files/LifeBarta/Life-Bartha-2016.pdf');
        die();
    }

    public function sebaBoxAction()
    { }

    public function claimPendingAction()
    { }
}
