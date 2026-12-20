<?php
namespace Filic\Controllers;

use Filic\Models\News;
use Filic\Models\TrainingSchedules;

/**
 * Display the "Training Academy" page.
 */
class TrainingacademyController extends ControllerBase
{

    /**
     * Default action. Set the public layout (layouts/public.volt)
     */
    public function initialize()
    {
        $this->tag->setTitle("Fareast Islami Life");

        $this->view->setTemplateBefore('public');
        $news = news::find(array(
            "conditions" => "isActive = 1 AND isHome  = 1",
            "order" => "id DESC"
        ));
        $this->view->news = $news;
    }
    public function indexAction()
    {
        $schedules = TrainingSchedules::find(array(
            "conditions" => "isActive = 1",
            "order" => "id DESC"
        ));
        $this->view->schedules = $schedules;
    }

    public function trainingCoursesAction()
    {
        $this->tag->prependTitle("Training Courses - ");
    }

    public function trainingCouncilAction()
    {
        $this->tag->prependTitle("Training Council - ");
    }

    public function scheduleDetailsAction($id)
    {
        $schedule = TrainingSchedules::findFirstById($id);
        $this->view->schedule = $schedule;
    }
}
