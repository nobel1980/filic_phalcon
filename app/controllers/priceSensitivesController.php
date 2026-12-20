<?php
namespace Filic\Controllers;

use Phalcon\Tag;
use Phalcon\Mvc\Model\Criteria;
use Phalcon\Paginator\Adapter\Model as Paginator;
use Filic\Forms\ShareFilesForm;
use Filic\Models\ShareFiles;



/**
 * Filic\Controllers\pricesSensitivesController
 * CRUD to manage Price Sensitives
 */
class priceSensitivesController extends ControllerBase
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
        $share = ShareFiles::find();

        $paginator = new Paginator(array(
            "data" => $share,
            "limit" => 10,
            "page" => $numberPage
        ));

        $this->view->page = $paginator->getPaginate();
    }


    /**
     * Creates a News
     */
    public function createAction()
    {
        $this->view->form = new ShareFilesForm(Null);

        if ($this->request->isPost()) {
            $share = new ShareFiles();
            $share->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'description' => $this->request->getPost('description'),
                'post_date' => $this->request->getPost('post_date'),
                'isActive' => $this->request->getPost('isActive')
            ));
//var_dump($news);exit;
            //add image
            if ($this->request->hasFiles() == true) {
                $baseLocation = 'files/PriceSensitiveInfo/';


                // Print the real file names and sizes
                foreach ($this->request->getUploadedFiles() as $file) {
                    $unique_filename = $this->get_random_filename();
                    $share->size = $file->getSize();
                    $share->original_name = $file->getName();
                    $share->file_name = $unique_filename;
                    $share->extension = $file->getExtension();
                }

                if (!$share->save()) {
                    $this->flash->error($share->getMessages());
                } else {
                    $file->moveTo($baseLocation . $unique_filename . "." . $file->getExtension());

                    $this->flash->success("File was created successfully");
                    return $this->response->redirect("priceSensitives");
                }
            }
        }
    }

    /**
     * Saves the share file from the 'edit' action
     */
    public function editAction($id)
    {
        $share = ShareFiles::findFirstById($id);

        if (!$share) {
            $this->flash->error("file was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if ($this->request->isPost()) {

            $share->assign(array(
                'title' => $this->request->getPost('title', 'striptags'),
                'description' => $this->request->getPost('description'),
                'post_date' => $this->request->getPost('post_date'),
                'isActive' => $this->request->getPost('isActive')

            ));
            $tempfile =  $share->file_name;
            $tempext =  $share->extension;

            //add image
            if ($this->request->hasFiles(true)) {
                //var_dump($this->request->hasFiles());exit;
                $baseLocation = 'files/PriceSensitiveInfo/';
                $dumpLocation = 'files/Dump/';

                // Print the real file names and sizes
                foreach ($this->request->getUploadedFiles() as $file) {
                    $unique_filename = $this->get_random_filename();
                    $share->size = $file->getSize();
                    $share->original_name = $file->getName();
                    $share->file_name = $unique_filename;
                    $share->extension = $file->getExtension();
                }

                if (!$share->save()) {
                    $this->flash->error($share->getMessages());
                } else {
                    rename("$baseLocation$tempfile.$tempext", "$dumpLocation$tempfile.$tempext");
                    $file->moveTo($baseLocation . $unique_filename . "." . $file->getExtension());
                    $this->flash->success("File  was update successfully");
                    return $this->response->redirect("priceSensitives");
                }
            }else{
                if (!$share->save()) {
                    $this->flash->error($share->getMessages());
                } else {
                    $this->flash->success("File  was update successfully");
                    return $this->response->redirect("priceSensitives");
                }
            }
        }

        $this->view->share = $share;

        $this->view->form = new ShareFilesForm ($share, array(
            'edit' => true
        ));
    }

    /**
     * Deletes a Director profile
     *
     * @param int $id
     */
    public function deleteAction($id)
    {
        $share = ShareFiles::findFirstById($id);
        if (!$share) {
            $this->flash->error("File was not found");
            return $this->dispatcher->forward(array(
                'action' => 'index'
            ));
        }

        if (!$share->delete()) {
            $this->flash->error($share->getMessages());
        } else {
            $this->flash->success("Price Sensitive Information was deleted");
        }

        return $this->dispatcher->forward(array(
            'action' => 'index'
        ));
    }

    public function get_random_filename()
    {
        $length = 20;
        $key = '';
        $keys = array_merge(range(0, 9), range('a', 'z'));

        for ($i = 0; $i < $length; $i++) {
            $key .= $keys[array_rand($keys)];
        }

        return $key;
    }
}
