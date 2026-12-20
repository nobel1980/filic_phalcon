<?php
namespace Filic\Controllers;
use Filic\Models\Files;
use Filic\Models\Pages;
use Filic\Models\News;
/**
 * Display the "About" page.
 */
class financialInformationController extends ControllerBase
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
        $this->tag->prependTitle("Financial Information - ");
        $share= Pages::findFirst('id=3');
        $this->view->share = $share;
    }

    public function valueAddStatementAction()
    {
        $this->tag->prependTitle("Market Value - ");
        $valstat= Pages::findFirst('id=5');
        $this->view->valstat = $valstat;
    }

    public function financialStatementAction()
    {
        $this->tag->prependTitle("Financial Statement - ");
        $report = Files::find(array(
            "conditions" => "report_quarter != 4 AND status = 1",
            "order"=> "id DESC"));
        $this->view->report = $report;
    }

    public function annualReportsAction()
    {
        $this->tag->prependTitle("Annual Reports - ");
        $report = Files::find(array(
            "conditions" => "report_quarter = 4 AND status = 1",
            "order"=> "id DESC"));
        $this->view->report = $report;
    }

    public function directorReportAction()
    {
        $directorRpt= Pages::findFirst('id=9');
        $this->view->directorRpt = $directorRpt;
    }

    public function complainceCertificateAction()
    {
        $cmpCertificate = Pages::findFirst('id=11');
        $this->view->cmpCertificate = $cmpCertificate;
    }

    public function complainceReportAction()
    {
        $cmpReport = Pages::findFirst('id=12');
        $this->view->cmpReport = $cmpReport;
    }

    public function reportsAction()
    {

        $report = Files::find(array(
            "order"=> "id DESC"));

        //var_dump($report);exit;

        $this->view->report = $report;
    }

    public function reportDetailsAction($id){
        $report = files::findFirstById($id);
        $this->view->report = $report;
    }

    public function reportDetailAction($id){
        $report = files::findFirstById($id);
        $this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_NO_RENDER);
        header("Cache-Control: must-revalidate, post-check=0, pre-check=0");
        header('Content-Description: File Transfer');
        header('Content-type: ' . $report->extension);
        header('Content-length: ' . $report->size);
        header('Content-Disposition: attachment; filename="'.$report->original_name.'"');
        readfile('files/FinacialReports/'.$report->file_name.'.'.$report->extension);
        die();
    }
}
