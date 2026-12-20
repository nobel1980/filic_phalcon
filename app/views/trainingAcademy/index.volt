<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <h1>Training Schedule</h1>
                <hr class="colorgraph">
                <div class="row margin-bottom">
                    <div class="col-md-12">
                        <div class="panel panel-success">
                            <div class="panel-heading">
                                <h3 class="panel-title">
                                    All Training Information
                                </h3>
                            </div>
                            <div class="panel-body">
                                <table class="table table-hover" id="dev-table">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Name</th>
                                            <th>Date</th>
                                            <th>Participants List</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    {% for schedule in schedules %}
                                        <tr>
                                            <td>{{ loop.index }}</td>
                                            <td>{{ link_to("trainingAcademy/scheduleDetails/" ~ schedule.id,  schedule.title ) }}</td>
                                            <td>{{ schedule.training_date }}</td>
                                            <td>{{ link_to("trainingAcademy/scheduleDetails/" ~ schedule.id ,'Details') }} </td>
                                        </tr>
                                    {% endfor %}
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>  <!-- .row -->
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/trainingSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>
