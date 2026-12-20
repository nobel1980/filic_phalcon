<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <div class="row">
                    <h2 id="timeline">Career with Fareast</h2>
                    <hr class="colorgraph">
                    <div class="col-lg-12 col-sm-12 col-md-12">
                        <div class="btn-pref btn-group btn-group-justified btn-group-lg" role="group" aria-label="...">
                            <div class="btn-group" role="group">
                                <button type="button" id="founder" class="btn btn-filic" href="#tab1" data-toggle="tab"><span>Current Job</span>
                                </button>
                            </div>
                            <div class="btn-group" role="group">
                                <button type="button" id="chairman" class="btn btn-default" href="#tab2" data-toggle="tab"><span>Old Job post</span>
                                </button>
                            </div>
                        </div>
                        <div class="well">
                            <div class="tab-content">
                                <div class="tab-pane fade in active" id="tab1">
                                    <p>Fareast Islami life Insurance Company Limited invites applications from Bangladeshi citizen for the following positions:</p>
                                    <table class="table">
                                        <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Position</th>
                                            <th>Closing Date</th>
                                            <th>Details</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <tr>
                                            <td>1</td>
                                            <td>{{ link_to("careers/currentDetails", "Head Of Group Insurance" ) }}</td>
                                            <td>28.03.2018</td>
                                            <td>{{ link_to("careers/currentDetails",'Details' ) }}</td>
                                        </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="tab-pane fade in" id="tab2">
                                    <p>Fareast Islami life Insurance Company Limited invites applications from Bangladeshi citizen for the following positions:</p>
                                    <table class="table">
                                        <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Position</th>
                                            <th>Closing Date</th>
                                            <th>Details</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <tr>
                                            <td>1</td>
                                            <td>{{ link_to("careers/details", "Chief Underwriter" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>2</td>
                                            <td>{{ link_to("careers/details", "Software Support Engineer" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>3</td>
                                            <td>{{ link_to("careers/details", "Assistant Programmer" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>4</td>
                                            <td>{{ link_to("careers/details", "Hardware Support Engineer" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>5</td>
                                            <td>{{ link_to("careers/details", "Network Support Engineer" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>6</td>
                                            <td>{{ link_to("careers/details", "Data Center Support Engineer" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>7</td>
                                            <td>{{ link_to("careers/details", "Multimedia Support Technician" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>8</td>
                                            <td>{{ link_to("careers/details", "Cable Puller" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>9</td>
                                            <td>{{ link_to("careers/details", "Database Administrator" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>10</td>
                                            <td>{{ link_to("careers/details", "Apps Developer" ) }}</td>
                                            <td>15.12.2017</td>
                                            <td>{{ link_to("careers/details",'Details' ) }}</td>
                                        </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/financialSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>