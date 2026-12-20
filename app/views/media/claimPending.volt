<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-9">
                <div class="container">
                    <div class="col-md-9">
                        <h2 id="timeline">Unsettled Claim Information</h2>
                        <hr class="colorgraph">
                        <table class="table">
                            <tbody>
                                <tr>
                                    <td style = "font-size: 18px;" >Unsettled Claim Information</td>
                                    <td>{{ link_to("files/common/Unsettle_Claim_Information.pdf",'Unsettled Claim Information') }}</td>
                                    <td>{{ link_to("files/common/Unsettle_Claim_Information.pdf" ,'<img src="/filic_phalcon/images/icon_pdf.png">View' ) }}</td>
                                </tr>
                                <tr>
                                    <td style = "font-size: 18px;" >Unsettled Claim Information2</td>
                                    <td>{{ link_to("files/common/Unsettle_Claim_Information.pdf",'Unsettled Claim Information') }}</td>
                                    <td>{{ link_to("files/common/Unsettle_Claim_Information.pdf" ,'<img src="/filic_phalcon/images/icon_pdf.png">View' ) }}</td>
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

<style>
    h2,td {font-family: kalpurushregular!important; }
    h2 {color: #01984d;}
    td a {font-size: 16px; text-decoration: none;}
</style>



<script>
    $(function () {


        // doc viewer
        $('a.viewer').media({width: 720, height: 600});
        // Slideshow 4
        $("#front-image-slider").responsiveSlides({
            auto: true,
            pager: false,
            nav: true,
            speed: 2000,
            maxwidth: 960,
            namespace: "callbacks"
        });
    });
</script>