<?php
namespace Filic\Controllers;

use Filic\Models\Products;
use Filic\Models\News;

/**
 * Display the "About" page.
 */
class ProductPlanController extends ControllerBase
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
        $this->tag->prependTitle("Product English - ");
        $ekok = Products::find("parent=1");
        $this->view->ekok = $ekok;

        $sb = Products::find("parent=2");
        $this->view->sb = $sb;

        $group = Products::find("parent=3");
        $this->view->group = $group;
    }

    public function banglaAction()
    {
        $this->tag->prependTitle("Product Bangla - ");
        $ekok = Products::find("parent=1");
        $this->view->ekok = $ekok;

        $sb = Products::find("parent=2");
        $this->view->sb = $sb;

        $group = Products::find("parent=3");
        $this->view->group = $group;
    }

    public function banglaNewAction()
    {
        $this->tag->prependTitle("Product Bangla - ");
        $ekok = Products::find("parent=1");
        $this->view->ekok = $ekok;

        $sb = Products::find("parent=2");
        $this->view->sb = $sb;

        $group = Products::find("parent=3");
        $this->view->group = $group;
    }

    public function detailsAction($id)
    {
        $product = Products::findFirstById($id);
        $this->view->product = $product;
        $this->tag->prependTitle($product->title);
    }

    public function detailsBnAction($id)
    {
        $product = Products::findFirstById($id);
        $this->view->product = $product;
        $this->tag->prependTitle($product->title);
    }

    public function detailsHtmlAction()
    {
    }

    public function getdetailAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $productid = $this->request->getQuery("id");
            $product= Products::findFirstById($productid);
        }

        $product_detail = $product->description;

        $html = "<div class='modal-header modal-header-success'>
                <button type='button' class='close' data-dismiss='modal'>&times;</button>
            </div>
            <div id='printThis' class='modal-body director'>"
                .$product_detail.
            "</div>
            <div class='modal-footer'>
                <button id='btnPrint' type='button' class='btn btn-primary' onclick='modalPrint()'>Print</button>
                <button type='button' class='btn btn-success' data-dismiss='modal'>Close</button>
            </div>";

        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent($html);
        return $response;
    }

    public function getdetailbnAction()
    {
        $this->view->disable();
        if (($this->request->isPost()) && ($this->request->isAjax() == true)) {
            $productid = $this->request->getQuery("id");
            $product= Products::findFirstById($productid);
        }
        $product_detail = $product->description_bn;

        $html = "<div class='modal-header modal-header-success'>
                <button type='button' class='close' data-dismiss='modal'>&times;</button>
            </div>
            <div id='printThis' class='modal-body director'>"
            .$product_detail.
            "</div>
            <div class='modal-footer'>
                <button id='btnPrint' type='button' class='btn btn-primary' onclick='modalPrint()'>Print</button>
                <button type='button' class='btn btn-success' data-dismiss='modal'>Close</button>
            </div>";

        $response = new \Phalcon\Http\Response();
        $response->setContentType('application/json', 'UTF-8');
        $response->setContent($html);
        return $response;
    }
}
