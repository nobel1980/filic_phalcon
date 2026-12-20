<?php
namespace Filic\Controllers;

use Phalcon\Tag;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;
use Filic\Forms\ProductsForm;
use Filic\Models\Products;
use Filic\Models\ProductCriteria;
use Filic\Models\ProductBenefits;



/**
 * Filic\Controllers\ProductsController
 * CRUD to manage Products
 */
class ProductsController extends ControllerBase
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
        $page= Products::find();

        $paginator = new Paginator(array(
            "data" => $page,
            "limit" => 10,
            "page" => $numberPage
        ));

        $this->view->page = $paginator->getPaginate();
    }

    /**
     * Creates a Product
     */

    public function createAction()
    {
        $this->view->form = new ProductsForm(Null);
        //$criaCount = $this->request->getPost('rowCriteria');

        if ($this->request->isPost()) {
            $countRow =count($this->request->getPost("ecname"));
            $criterias = [];
            $ecname = $this->request->getPost("ecname");
            $ecdes  =$this->request->getPost("ecdes");
            $bcname =$this->request->getPost("bcname");
            $bcdes =$this->request->getPost("bcdes");

            for($i =0; $i < $countRow ; $i++)
            {
                $criterias[$i] =array($ecname[$i],$ecdes[$i],$bcname[$i],$bcdes[$i]) ;

            }
            //echo "<pre>";print_r($criterias[1][0]);exit;
            $criteria_success = 0;
            $product_criteria = [];
            for($i = 0; $i < $countRow; $i++)
            {
                $product_criteria[$i] = new ProductCriteria();
                $product_criteria[$i]->title = $criterias[$i][0];
                $product_criteria[$i]->description = $criterias[$i][1];
                $product_criteria[$i]->title_bn = $criterias[$i][2];
                $product_criteria[$i]->description_bn = $criterias[$i][3];

                if (!$product_criteria[$i]->save()) {
                    $criteria_success = 0;
                    break;
                } else {
                    $criteria_success++;
                }
            }
            //echo "<pre>";print_r($criterias);exit;

            /*$product = new Products();
            $product->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'title_bn' => $this->request->getPost('title_bn', 'striptags'),
                'description' => $this->request->getPost('description'),
                'description_bn' => $this->request->getPost('description_bn'),
                'parent' => $this->request->getPost('parent')
            ));



            if (!$product->save()) {
                $this->flash->error($product->getMessages());
            } else */
        }
    }

    public function create1Action()
    {
        $this->view->form = new ProductsForm(Null);

        if ($this->request->isPost()) {
            var_dump($this->request->getPost('title', 'striptags'));exit;

            $product = new Products();
            $product->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'title_bn' => $this->request->getPost('title_bn', 'striptags'),
                'description' => $this->request->getPost('description'),
                'description_bn' => $this->request->getPost('description_bn'),
                'parent' => $this->request->getPost('parent')
            ));

            if (!$product->save()) {
                $this->flash->error($product->getMessages());
            } else {
                ////////////////////////////////////////////////////////

                $countRow =count($this->request->getPost("ecname"));
                $criterias = [];
                $ecname = $this->request->getPost("ecname");
                $ecdes  =$this->request->getPost("ecdes");
                $bcname =$this->request->getPost("bcname");
                $bcdes =$this->request->getPost("bcdes");

                for($i =0; $i < $countRow ; $i++)
                {
                    $criterias[$i] =array($ecname[$i],$ecdes[$i],$bcname[$i],$bcdes[$i]) ;

                }
                //echo "<pre>";print_r($criterias[1][0]);exit;
                $criteria_success = 0;
                $product_criteria = [];
                for($i = 0; $i < $countRow; $i++)
                {
                    $product_criteria[$i] = new ProductCriteria();

                    $infodetails[$i]->product_id = $product->id;
                    $product_criteria[$i]->title = $criterias[$i][0];
                    $product_criteria[$i]->description = $criterias[$i][1];
                    $product_criteria[$i]->title_bn = $criterias[$i][2];
                    $product_criteria[$i]->description_bn = $criterias[$i][3];

                    if (!$product_criteria[$i]->save()) {
                        $criteria_success = 0;
                        break;
                    } else {
                        $criteria_success++;
                    }
                }

                if($criteria_success>0)
                {
                    $this->flash->success("Data was created successfully");
                    Tag::resetInput();
                }
                else
                {
                    //===========TOTODODO============//
                    //RollBack//
                    //===========TOTODODO============//
                    $this->flash->error($criterias[$j]->getMessages());
                }
                ///////////////////////////////////////////////////////

            }
        }
    }

    public function createOldAction()
    {
        $this->view->form = new ProductsForm(Null);

        if ($this->request->isPost()) {
            $product = new Products();
            $product->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'title_bn' => $this->request->getPost('title_bn', 'striptags'),
                'description' => $this->request->getPost('description'),
                'description_bn' => $this->request->getPost('description_bn'),
                'parent' => $this->request->getPost('parent')
            ));

            if (!$product->save()) {
                $this->flash->error($product->getMessages());
            } else {
                $this->flash->success("Product was updated successfully");
                return $this->response->redirect("products");
            }
        }
    }

    /**
     * Saves the products from the 'edit' action
     */
    public function editAction($id)
    {
        $product = Products::findFirstById($id);
        if (!$product) {
            $this->flash->error("Page was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if ($this->request->isPost()) {

            $product->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'title_bn' => $this->request->getPost('title_bn', 'striptags'),
                'description' => $this->request->getPost('description'),
                'description_bn' => $this->request->getPost('description_bn'),
                'parent' => $this->request->getPost('parent')
            ));

            if (!$product->save()) {
                $this->flash->error($product->getMessages());
            } else {
                //var_dump($product);exit();
                $this->flash->success("Product was updated successfully");
                return $this->response->redirect("products");
            }
        }

        $this->view->pages = $product;

        $this->view->form = new ProductsForm($product, array(
            'edit' => true
        ));
    }

    /**
     * Deletes a products
     *
     * @param int $id
     */
    public function deleteAction($id)
    {
        $product = Products::findFirstById($id);
        if (!$product) {
            $this->flash->error("Page was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if (!$product->delete()) {
            $this->flash->error($product->getMessages());
        } else {
            $this->flash->success("Page was deleted");
        }

        return $this->dispatcher->forward(array(
            'action' => 'index'
        ));
    }
}
