<?php
namespace Filic\Controllers;

/**
 * Display the "error" page.
 */
class ErrorController extends ControllerBase
{
    public function indexAction()
    {
        $this->view->setTemplateBefore('private');
    }
}
