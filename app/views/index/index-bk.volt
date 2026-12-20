{{ stylesheet_link('fonts/font-awesome.min.css') }}
{{ stylesheet_link('css/bootstrap-theme.min.css') }}
{{ content() }}

<main class="main-content">
<div class ="container">
<div class="margin-top row">
<div id= "left-content" class="col-md-8">
    <div class="row margin-bottom">
        <div class="col-sm-12">
            <div id="myCarousel" class="carousel slide" data-ride="carousel">
                <!-- Indicators -->
                <ol class="carousel-indicators">
                    <li data-target="#myCarousel" data-slide-to="0" class="active"></li>
                    <li data-target="#myCarousel" data-slide-to="1"></li>
                    <li data-target="#myCarousel" data-slide-to="2"></li>
                </ol>

                <!-- Wrapper for slides -->
                <div class="carousel-inner" role="listbox">
                    <div class="item active">
                        {{ image("images/slider/1.jpg", "alt": "fareast") }}
                    </div>

                    <div class="item">
                        {{ image("images/slider/2.jpg", "alt": "fareast") }}
                    </div>

                    <div class="item">
                        {{ image("images/slider/3.jpg", "alt": "fareast") }}
                    </div>
                </div>
            </div> <!-- End image slider -->
        </div> <!-- /.col-sm-12 -->
    </div>  <!-- .row -->
    <div class="notice-box">
        <div class="row">
            <div class="col-md-12">
                <div class="panel panel-default">
                    <div class="panel-heading"> <span class="glyphicon glyphicon-list-alt"></span><b>Notice Board</b></div>
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-xs-2 notice-icon">
                                {{ image("images/notice.png", "alt": "notice") }}
                            </div>
                            <div class="col-xs-10">
                                <ul class="notice-board">
                                    <li class="news-item">
                                        <table cellpadding="4">
                                            <tr>
                                                <td><a href="{{ url('tenders/index')  }}"> Tender notice: Purchase Brand computer, Dot Printer, Scanner, UPS etc. </a></td>
                                            </tr>
                                        </table>
                                    </li>
                                    <li class="news-item">
                                        <table cellpadding="4">
                                            <tr>
                                                <td><a href="{{ url('financialInformation/reportDetails/19')  }}"> Third quarter statement 2016 has been released.</a></td>
                                            </tr>
                                        </table>
                                    </li>
                                    <li class="news-item">
                                        <table cellpadding="4">
                                            <tr>
                                                <td>Fareast insurance has inaugurated own data center for better services. </td>
                                            </tr>
                                        </table>
                                    </li>
                                    <li class="news-item">
                                        <table cellpadding="4">
                                            <tr>
                                                <td><a href="{{ url('media/details/1')  }}"> Rajanighada Audtorium innagurate at 19th floor, Fareast Tower.</a></td>
                                            </tr>
                                        </table>
                                    </li>
                                    <li class="news-item">
                                        <table cellpadding="4">
                                            <tr>
                                                <td>Need Help, call our helpline number 096130000123.</td>
                                            </tr>
                                        </table>
                                    </li>
                                    <li class="news-item">
                                        <table cellpadding="4">
                                            <tr>
                                                <td>Price sensitive information January 2017 has been released.</td>
                                            </tr>
                                        </table>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="panel-footer"> </div>
                </div>
            </div>
        </div>
    </div>
    <div class="CatGroup">
        <div class="row">
            <div class="col-md-6 col-xs-12">
                <div id="insurance" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-insurance" class="btn-style theme-btn">
                            <a>Insurance Plans</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('ProductPlan')  }}">{{ image("images/arrow-left.png") }} Child Protection</a></li>
                                <li class="list-group-item"><a href="{{ url('ProductPlan')  }}">{{ image("images/arrow-left.png") }} Fixed Deposite</a></li>
                                <li class="list-group-item"><a href="{{ url('ProductPlan')  }}">{{ image("images/arrow-left.png") }} Retirement Plan</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="service" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-service" class="btn-style theme-btn">
                            <a>Digital Services</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="http://103.254.85.142/policy"><img src="images/arrow-left.png">Find policy statement</a></li>
                                <li class="list-group-item"><a href="#"><img src="images/arrow-left.png">Download Apps for Android</a></li>
                                <li class="list-group-item"><a href="{{ url('digitalServices/epayment')  }}">{{ image("images/arrow-left.png") }} Online Payment</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
        </div> <!--row-->
        <div class="row">
            <div class="col-md-6 col-xs-12">
                <div id="office" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-office" class="btn-style theme-btn">
                            <a>Office Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('OfficeInformation/locationwise')  }}">{{ image("images/arrow-left.png") }} Area wise  Office </a></li>
                                <li class="list-group-item"><a href="{{ url('OfficeInformation')  }}">{{ image("images/arrow-left.png") }} Divisional Office </a></li>
                                <li class="list-group-item"><a href="{{ url('OfficeInformation')  }}">{{ image("images/arrow-left.png") }} Zonal Office </a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div><!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="finance" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-finance" class="btn-style theme-btn">
                            <a>Finantial Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('financialInformation/index')  }}">{{ image("images/arrow-left.png") }} Financial Statement</a></li>
                                <li class="list-group-item"><a href="{{ url('financialInformation/annualReports')  }}">{{ image("images/arrow-left.png") }} Annual Reports</a></li>
                                <li class="list-group-item"><a href="{{ url('financialInformation/valueAddStatement')  }}">{{ image("images/arrow-left.png") }} Value Added Statement</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div><!--col-md-6-->
        </div> <!--row-->
        <div class="row">
            <div class="col-md-6 col-xs-12">
                <div id="business-info" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-buss-info" class="btn-style theme-btn">
                            <a>Business Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('businessInformation/businessAnalysis')  }}">{{ image("images/arrow-left.png") }} Business Analysis</a></li>
                                <li class="list-group-item"><a href="{{ url('businessInformation/index')  }}">{{ image("images/arrow-left.png") }} Business Summary</a></li>
                                <li class="list-group-item"><a href="{{ url('financialInformation/valueAddStatement')  }}">{{ image("images/arrow-left.png") }} Growth of Assets</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="claim" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-claim" class="btn-style theme-btn">
                            <a>Claim Settlement</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('claimSettlement/claimInformation')  }}">{{ image("images/arrow-left.png") }} Claim News</a></li>
                                <li class="list-group-item"><a href="{{ url('claimSettlement/rules')  }}">{{ image("images/arrow-left.png") }} Claim Settlement Procedure </a></li>
                                <li class="list-group-item"><a href="{{ url('claimSettlement/index')  }}">{{ image("images/arrow-left.png") }} Application Tracking</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
        </div><!--row-->
        <div class="row">
            <div class="col-md-6 col-xs-12">
                <div id="training" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-training" class="btn-style theme-btn">
                            <a>Training Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('trainingAcademy/index')  }}">{{ image("images/arrow-left.png") }} Training Schedule</a></li>
                                <li class="list-group-item"><a href="{{ url('trainingAcademy/trainingCourses')  }}">{{ image("images/arrow-left.png") }} Training Courses</a></li>
                                <li class="list-group-item"><a href="{{ url('trainingAcademy/trainingCouncil')  }}">{{ image("images/arrow-left.png") }} Academic Council</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="others" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-others" class="btn-style theme-btn">
                            <a>Others</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('media/lifeBarta')  }}">{{ image("images/arrow-left.png") }} Life Barta</a></li>
                                <li class="list-group-item"><a href="{{ url('media/formDownload')  }}">{{ image("images/arrow-left.png") }} Form Download</a></li>
                                <li class="list-group-item"><a href="{{ url('contacts/webmail')  }}">{{ image("images/arrow-left.png") }} Webmail Login</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div><!--col-md-6-->
        </div> <!--row-->
    </div> <!-- end CatGroup-->
    <div class="about-us row row-padding">
        <div class="panel bg-color-pine-green">
            <div class="panel-heading">
                <h4 style="text-align: center;">About Us</h4>
            </div>
            <div class="col-md-12 col-sm-12 col-xs-12 award">
                <div class="media">
                    <a class="media-left" href="#">
                        {{ image("images/award/fareast_tower.jpg", "alt": "tower", "class" : "media-object") }}
                    </a>
                    <div class="media-body">
                        <p>A leading third generation company in the insurance sector, Fareast Islami Life Insurance Comapny Limited started its journey on May 29, 2000. By the passing of time the company has consolidated its strength manifold through extending its business rapidly while ensuring sustanable growth. The company has been rendering life insurance business and services through its 23 Divisional Offices, 103 Service Center Offices, 252 Zonal Offices and 635 Premium collection centers  throughout Bangladesh.</p>
                        <p>At present the authorized capital of the company is taka1000 million and paid up capital is taka 622.85 million. As on 31 December 2016 total number of shareholders were 9,845 and round the year the company has held the position at CSE 30 Index of the Chittagong Stock Exchange Limited. The shares of the company are traded both in Dhaka and Chittagong Stock Exchanges Limited in the catagory "A" from the beginning. The total market value of the company's shares is taka 3892.85 million as on 31 December 2016.</p>
                        <p>Financial performance of the company is very strong and positive. Total assets of the company as at 31 December 2016 stood at taka 41,320.58 million and life fund taka 31,297.26 million.</p>
                    </div>
                </div>
            </div>
        </div>
    </div> <!-- End achement -->
</div><!-- End Left content -->
<div id= "right-content" class="col-md-4 col-xs-12">
    <div class="care">
        <div class="row">
            <div class="col-xs-6 col-md-6">
                <div class="thumbnail">
                    {{ image("images/Directors/Khaleque.jpg", "alt": "M. A. Khaleque") }}
                </div>
            </div>
            <div class="col-xs-6 col-md-6">
                <div class="thumbnail">
                    {{ image("images/Directors/Chairmain sir.jpg", "alt": "Nazrul Islam") }}
                </div>
            </div>
            <div class="col-lg-12 col-sm-12 col-md-12">
                <div class="btn-pref btn-group btn-group-justified btn-group-lg" role="group" aria-label="...">
                    <div class="btn-group" role="group">
                        <button type="button" id="founder" class="btn btn-filic" href="#tab1" data-toggle="tab"><span>M A Khaleque</span>
                            <div class="hidden-xs">Founder</div>
                        </button>
                    </div>
                    <div class="btn-group" role="group">
                        <button type="button" id="chairman" class="btn btn-default" href="#tab2" data-toggle="tab"><span>Md Nazrul Islam</span>
                            <div class="hidden-xs">Chairman</div>
                        </button>
                    </div>
                </div>
                <div class="well">
                    <div class="tab-content">
                        <div class="tab-pane fade in active" id="tab1">
                            <p>Mr. M. A. Khaleque, one of the noble entrepreneurs and Organizer of Bank, Insurance Company and Financial Institutions of the Country, initiated and in association with some prominent sponsors, bankers, retired Government Secretary founded Prime Islami Life Insurance Limited.</p>
                            <div class="pull-right">
                                <a href="{{ url('weAre/profile/21')  }}">{{ image("images/arrow.png", "class":"icon") }} more</a>
                            </div>
                        </div>
                        <div class="tab-pane fade in" id="tab2">
                            <p>Mr. Md. Nazrul Islam, one of the fame names in Business sector across the world. After graduation he engaged in business and for the last 26 years he established a good number of Industries, Financial institutes, Bank, Insurance Company.</p>
                            <div class="pull-right">
                                <a href="{{ url('weAre/profile/1')  }}">{{ image("images/arrow.png", "class":"icon") }} more</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id = "news" class="row margin-top">
        <div class="col-sm-12 CatNewsList">
            <div class="panel panel-primary">
                <div class="panel-heading"><a href="{{ url('media/index')  }}">News and Events</a></div>
                {% for news in news %}
                    <div class="media">
                        <div class="media-left">
                            {#{{ image("files/News/" ~ news.file_name ~ "." ~ news.extension) }}#}
                        </div>
                        <div class="media-body">
                            {{ link_to("media/details/" ~ news.id,  news.title ) }}
                        </div>
                    </div>
                {% endfor %}
                <div class="pull-right">
                    <a href="{{ url('media')  }}">{{ image("images/arrow.png", "class":"icon") }} more</a>
                </div>
            </div>
        </div><!-- /.col-sm-4 -->
    </div><!-- End news , .row -->
    <div class="winner">
        <h3>Fareast Awards</h3>
        <hr class="colorgreen">
        <div class="row">
            <div class="col-md-8 col-md-offset-2">
                <div class="carousel slide" id="fade-quote-carousel" data-ride="carousel" data-interval="3000">
                    <!-- Carousel indicators -->
                    <ol class="carousel-indicators">
                        <li data-target="#fade-quote-carousel" data-slide-to="0" class="active"></li>
                        <li data-target="#fade-quote-carousel" data-slide-to="1"></li>
                    </ol>
                    <!-- Carousel items -->
                    <div class="carousel-inner">
                        <div class="active item">
                            <div class="profile-circle" style="background-image:url(images/award/europe.png)">
                            </div>
                            <blockquote>
                                <p>BIZZ Award 2015</p>
                            </blockquote>
                        </div>
                        <div class="item">
                            <div class="profile-circle" style="background-image:url(images/award/geneva.png)">
                            </div>
                            <blockquote>
                                <p>European Award 2014</p>
                            </blockquote>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="margin-top">
        <h3>Stock Exchange</h3>
        <hr class="colorgreen">
        <div class="row">
            <div class="col-xs-6 col-md-6">
                <div class="thumbnail" style="border: none;">
                    <a href="http://www.dse.com.bd/displayCompany.php?name=FAREASTLIF">
                        {{ image("images/common/dse.png", "alt": "dsc", "class":"media-object") }}
                    </a>
                </div>
            </div>
            <div class="col-xs-6 col-md-6">
                <div class="thumbnail" style="border: none;">
                    <a href="http://www.cse.com.bd/">
                        {{ image("images/common/cse.png", "alt": "dsc", "class":"media-object") }}
                    </a>
                </div>
            </div>
        </div>
    </div>
    <div id="social-sb" class="margin-top">
        <h3>Fareast In Facebook</h3>
        <hr class="colorgreen">
        <div class="fb-page"
             data-href="https://www.facebook.com/FareastIslamiLife/"
             data-width="380"
             data-hide-cover="false"
             data-show-facepile="false"
             data-show-posts="false">
        </div>
    </div>
    <div id="social-sb" class="margin-top">
        <h3>Fareast In Twitter</h3>
        <hr class="colorgreen">
        <a class="twitter-timeline" data-width="360" data-height="200" href="https://twitter.com/fareast_life">Tweets by fareast_life</a>
        </div>
    </div>
</div> <!-- End right content -->
</div>
</main>

<script async src="//platform.twitter.com/widgets.js" charset="utf-8"></script>

{{ javascript_include("js/jquery.bootstrap.newsbox.min.js") }}

<style>
    .panel ul
    {
        padding:0px;
        margin:0px;
        list-style:none;
    }

    .news-item
    {
        padding:4px 4px;
        margin:0px;
        border-bottom:1px dotted #555;
    }

    .news-item tr td a {color: #404040 ;}
</style>

<script type="text/javascript">
    $(function () {
        $(".notice-board").bootstrapNews({
            newsPerPage: 3,
            autoplay: true,
            pauseOnHover:true,
            direction: 'up',
            newsTickerInterval: 4000,
            onToDo: function () {
                //console.log(this);
            }
        });
    });

    /*facebook*/
    (function(d, s, id) {
        var js, fjs = d.getElementsByTagName(s)[0];
        if (d.getElementById(id)) return;
        js = d.createElement(s); js.id = id;
        js.src = "//connect.facebook.net/en_GB/sdk.js#xfbml=1&version=v2.8";
        fjs.parentNode.insertBefore(js, fjs);
    }(document, 'script', 'facebook-jssdk'));
</script>