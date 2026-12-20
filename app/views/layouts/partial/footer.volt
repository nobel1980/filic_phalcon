<footer>
    <div class="footer" id="footer">
        <div class="container">
            <div class="row">
                <div class="col-lg-3  col-md-3 col-sm-4 col-xs-12">
                    <h3> Useful Tools & Links</h3>
                    <ul>
                        <li><a href="{{ url('http://api.fareastislamilife.com/policy/')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Online Statement </a></li>
                        <li><a href="{{ url('/services/hospitals')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Network Hospitals </a></li>
                        <li><a href="{{ url('https://play.google.com/store/apps/details?id=com.fareastislamilife')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Apps for Android </a></li>
                        <li><a href="{{ url('http://api.fareastislamilife.com/filic_api/index')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Premium Calculator </a></li>
                    </ul>
                </div>
                <div class="col-lg-3  col-md-3 col-sm-4 col-xs-12">
                    <h3> Product Plan </h3>
                    <ul>
                        <li> <a href="{{ url('/productPlan/details/1')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Assurance Plan </a> </li>
                        <li> <a href="{{ url('/productPlan/details/8')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Child Protection Plan </a> </li>
                        <li> <a href="{{ url('/productPlan/details/11')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Islami Endowment Plan </a> </li>
                        <li> <a href="{{ url('/productPlan/details/18')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Monthly Savings Plan (MSP) </a> </li>
                    </ul>
                </div>
                <div class="col-lg-3  col-md-3 col-sm-4 col-xs-12">
                    <h3> Financial Information </h3>
                    <ul>
                        <li> <a href="{{ url('/financialInformation/index')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Stareholding Structure  </a> </li>
                        <li> <a href="{{ url('/financialInformation/valueAddStatement')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Value Added Statement </a> </li>
                        <li> <a href="{{ url('/financialInformation/financialStatement')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Financial Statements </a> </li>
                        <li> <a href="{{ url('/financialInformation/annualReports')  }}"><i class="fa fa-angle-double-right" aria-hidden="true"></i> Annual Reports </a> </li>
                    </ul>
                </div>

                <div class="col-lg-3  col-md-3 col-sm-6 col-xs-12 ">
                    <h3> Contact Us </h3>
                    <ul>
                        <li>
                            <address>
                                Fareast Tower, 35 Topkhana Road<br>
                                Dhaka - 1000. <br>
                                <i class="fa fa-phone"></i>  09613000123 <br>
                                <i class="fa fa-fax"></i> +88-02-9573077<br>
                                <i class="fa fa-envelope"></i> info@fareastislamilife.com<br>
                            </address>
                        </li>
                    </ul>

                </div>
            </div>
            <!--/.row-->
        </div>
        <!--/.container-->
    </div>
    <!--/.footer-->

    <div class="footer-bottom">
        <div class="container">
            <p class="pull-left"> Copyright © {{ date("Y") }} Fareast IT Department. All right reserved. </p>
            <div class="pull-right">
                <ul class="social">
                    <li> <a href="https://www.facebook.com/FareastIslamiLife"> <i class=" fa fa-facebook">   </i> </a> </li>
                    <li> <a href="https://twitter.com/fareast_life"> <i class="fa fa-twitter">   </i> </a> </li>
                    <li> <a href="https://www.youtube.com/FareastIslamiLife"> <i class="fa fa-youtube">   </i> </a> </li>
                </ul>
            </div>
        </div>
    </div>
    <!--/.footer-bottom-->
</footer>

<style type="text/css">
    .footer {
        background: #EDEFF1;
        height: auto;
        padding-bottom: 30px;
        position: relative;
        width: 100%;
        border-bottom: 1px solid #CCCCCC;
        border-top: 3px solid #01984d;
    }
    .footer p {
        margin: 0;
    }
    .footer img {
        max-width: 100%;
    }
    .footer h3 {
        border-bottom: 2px solid #03C03C;
        color: #54697E;
        font-size: 18px;
        font-weight: 600;
        line-height: 27px;
        padding: 40px 0 10px;
        text-transform: uppercase;
    }
    .footer ul {
        font-size: 15px;
        list-style-type: none;
        margin-left: 0;
        padding-left: 0;
        margin-top: 15px;
        color: #4D4D4D;
    }
    .footer ul li a {
        padding: 0 0 5px 0;
        display: block;
    }
    .footer ul li a:hover {text-decoration: none; color: #03C03C;}
    .footer a {
        color: #4D4D4D;
    }
    .social li {
        list-style-type: none;
        background: none repeat scroll 0 0 #B5B5B5;
        border: 2px solid #B5B5B5;
        -webkit-border-radius: 50%;
        -moz-border-radius: 50%;
        -o-border-radius: 50%;
        -ms-border-radius: 50%;
        border-radius: 50%;
        float: left;
        height: 36px;
        line-height: 36px;
        margin: 0 8px 0 0;
        padding: 0;
        text-align: center;
        width: 36px;
        transition: all 0.5s ease 0s;
        -moz-transition: all 0.5s ease 0s;
        -webkit-transition: all 0.5s ease 0s;
        -ms-transition: all 0.5s ease 0s;
        -o-transition: all 0.5s ease 0s;
    }
    .social li:hover {
        transform: scale(1.15) rotate(360deg);
        -webkit-transform: scale(1.1) rotate(360deg);
        -moz-transform: scale(1.1) rotate(360deg);
        -ms-transform: scale(1.1) rotate(360deg);
        -o-transform: scale(1.1) rotate(360deg);
    }
    .social li a {
        color: #EDEFF1;
    }
    .social li:hover {
        border: 2px solid #2c3e50;
        background: #2c3e50;
    }
    .social li a i {
        font-size: 16px;
        margin: 0 0 0 5px;
        color: #EDEFF1 !important;
    }
    .footer-bottom {
        background: #01984d;
        border-top: 1px solid #DDDDDD;
        padding-top: 10px;
        padding-bottom: 10px;
    }
    .footer-bottom p.pull-left {
        padding-top: 6px;
        color: #ffffff;
    }
</style>