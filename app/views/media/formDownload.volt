<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <h1>Forms Download</h1>
                <hr class="colorgraph">
                <div class="row margin-bottom">
                    <div class="col-md-12">
                        <div class="panel panel-success">
                            <div class="panel-heading">
                                <h3 class="panel-title">
                                    Important Forms Download
                                </h3>
                            </div>
                            <div class="panel-body">
                                <table class="table table-hover" id="dev-table">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Name</th>
                                            <th></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>1</td>
                                            <td>FMR (Full Medical Report)</td>
                                            <td>{{ link_to("files/common/Full-Medical-Report.pdf",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>2</td>
                                            <td>DGH (Declaration of good health)</td>
                                            <td>{{ link_to("files/common/Declaration-of-good-health.pdf",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>3</td>
                                            <td>Proposal Form</td>
                                            <td>{{ link_to("files/common/Proposal_Form.pdf",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>4</td>
                                            <td>Proxy Form</td>
                                            <td>{{ link_to("files/common/proxy-form.pdf",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>  <!-- .row -->
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/noticeSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>
