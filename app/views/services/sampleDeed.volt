<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8 sample-deed">
                <h2>Policy Deeds & documents</h2>
                <hr class="colorgraph">
                <div class="row margin-bottom">
                    <div class="col-md-12">
                        <div class="panel panel-filic">
                            <div class="panel-heading">
                                <h3 class="panel-title">
                                    Policy Deeds & Documents
                                </h3>
                            </div>
                            <div class="panel-body">
                                <table class="table table-hover" id="sample-deed-table">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Name</th>
                                            <th>File</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>1</td>
                                            <td>Bima Dolil</td>
                                            <td>{{ link_to("files/common/Bima_Dolil_Ekok_SB_MSP.pdf",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                        </tr>
                                            <td>2</td>
                                            <td>Passbook - FDPS</td>
                                            <td>{{ link_to("files/common/FDPS_Passbook.pdf",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                        </tr>
                                        <tr>
                                            <td>3</td>
                                            <td>Policy Schedule</td>
                                            <td>{{ link_to("files/common/Policy_Schedule_Ekok_Sarbojonin.pdf",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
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
<style>
    .sample-deed h2{color: #01984d;}
    .sample-deed h3 {color: #F8F8FF;}
    .panel-filic {border-color: #03C03C;}
    .panel-filic > .panel-heading {color:#3c763d;; background-color:#03C03C;}
    #sample-deed-table  tr td a :hover{color:#03C03C;}
</style>