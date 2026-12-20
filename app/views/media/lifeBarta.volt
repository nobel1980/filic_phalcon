<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-9">
                <div class="container">
                    <div class="col-md-9">
                        <h1 id="timeline"> <h1>Life Barta</h1></h1>
                        <hr class="colorgraph">
                        <table class="table">
                            <tbody>
                                <tr>
                                    <td>{{ link_to("media/lifeBartaDownload", "Life Barta October 2016" ) }}</td>
                                    <td>{{ link_to("media/lifeBartaDownload",'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/noticeSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>