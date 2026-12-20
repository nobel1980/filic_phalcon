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
                    {% for banner in banners %}
                        {% if loop.first %}
                            <li data-target="#myCarousel" data-slide-to={{ loop.index0 }} class="active"></li>
                        {% else %}
                            <li data-target="#myCarousel" data-slide-to={{ loop.index0 }}></li>
                        {% endif %}
                    {% endfor %}
                </ol>
                <div class="carousel-inner" role="listbox">
                    {% for banners in banners %}
                        {% if loop.first %}
                            <div class="item active">
                                {{ image("files/Banners/" ~ banners.file_name ~ "." ~ banners.extension,"alt": banners.title, "class":"linkfeat") }}
                                <div class="carousel-caption">
                                    <h3>{{ banners.title }}</h3>
                                </div>
                            </div>
                        {% else %}
                            <div class="item">
                                {{ image("files/Banners/" ~ banners.file_name ~ "." ~ banners.extension,"alt": banners.title, "class":"linkfeat") }}
                                <div class="carousel-caption">
                                    <h3>{{ banners.title }}</h3>
                                </div>
                            </div>
                        {% endif %}
                    {% endfor %}
                </div>


                <!-- Wrapper for slides -->
                {#<div class="carousel-inner" role="listbox">
                    <div class="item active">
                        {{ image("images/slider/01.jpg", "alt": "fareast") }}
                    </div>

                    <div class="item">
                        {{ image("images/slider/02.jpg", "alt": "fareast") }}
                    </div>

                    <div class="item">
                        {{ image("images/slider/03.jpg", "alt": "fareast") }}
                    </div>
                </div>#}
            </div> <!-- End image slider -->
        </div> <!-- /.col-sm-12 -->
    </div>  <!-- .row -->
    {#<div class="notice-box">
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
    </div>#}
    <div class="CatGroup">
        <div class="row">
            <div class="col-md-6 col-xs-12">
                <div id="insurance" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-insurance" class="btn-style theme-btn">
                            <a href="{{ url('ProductPlan') }}">Insurance Plans</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('ProductPlan')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i>  Child Protection</a></li>
                                <li class="list-group-item"><a href="{{ url('ProductPlan')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i>  Fixed Deposit</a></li>
                                <li class="list-group-item"><a href="{{ url('ProductPlan')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Retirement Plan</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="service" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-service" class="btn-style theme-btn">
                            <a href="{{ url('digitalServices') }}">Digital Services</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="http://103.254.85.142/policy"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i>Find policy statement</a></li>
                                <li class="list-group-item"><a href="#"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i>Download Apps for Android</a></li>
                                <li class="list-group-item"><a href="{{ url('digitalServices/epayment') }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Online Payment</a></li>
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
                            <a href="{{ url('OfficeInformation') }}">Office Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('OfficeInformation/locationwise')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Area wise  Office </a></li>
                                <li class="list-group-item"><a href="{{ url('OfficeInformation')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Divisional Office </a></li>
                                <li class="list-group-item"><a href="{{ url('OfficeInformation')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Zonal Office </a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div><!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="finance" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-finance" class="btn-style theme-btn">
                            <a href="{{ url('financialInformation') }}">Finantial Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('financialInformation/index')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Financial Statement</a></li>
                                <li class="list-group-item"><a href="{{ url('financialInformation/annualReports')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Annual Reports</a></li>
                                <li class="list-group-item"><a href="{{ url('financialInformation/valueAddStatement')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Value Added Statement</a></li>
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
                            <a href="{{ url('businessInformation/index') }}">Business Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('businessInformation/businessAnalysis')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Business Analysis</a></li>
                                <li class="list-group-item"><a href="{{ url('businessInformation/index')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Business Summary</a></li>
                                <li class="list-group-item"><a href="{{ url('financialInformation/valueAddStatement')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Growth of Assets</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="claim" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-claim" class="btn-style theme-btn">
                            <a href="{{ url('claimSettlement') }}">General Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('services/surrenderMaturity')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Surrender and Maturity</a></li>
                                <li class="list-group-item"><a href="{{ url('services/transfer')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Policy Transfer & Update</a></li>
                                <li class="list-group-item"><a href="{{ url('claimSettlement/rules')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Claim Settlement Rules </a></li>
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
                            <a href="{{ url('trainingAcademy') }}">Training Information</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('trainingAcademy/index')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Training Schedule</a></li>
                                <li class="list-group-item"><a href="{{ url('trainingAcademy/trainingCourses')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Training Courses</a></li>
                                <li class="list-group-item"><a href="{{ url('trainingAcademy/trainingCouncil')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Academic Council</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div> <!--col-md-6-->
            <div class="col-md-6 col-xs-12">
                <div id="others" class="CatGroup-item">
                    <div class="media">
                        <div id="btn-others" class="btn-style theme-btn">
                            <a href="{{ url('media/formDownload') }}">Others</a>
                        </div>
                        <div class="media-body">
                            <ul class="list-group">
                                <li class="list-group-item"><a href="{{ url('services/hospitals')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Network Hospitals</a></li>
                                <li class="list-group-item"><a href="{{ url('media/formDownload')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Form Download</a></li>
                                <li class="list-group-item"><a href="{{ url('contacts/webmail')  }}"><i class="fa fa-arrow-circle-right" aria-hidden="true"></i> Webmail Login</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div><!--col-md-6-->
        </div> <!--row-->
    </div> <!-- end CatGroup-->
    <div id="popular-product">
        <div class="row">
            <ul class="posts-box">
                <li>
                    <div class="product-card">
                        <a>
                            <img src="/filic_phalcon/images/popular_product/popular-product-01.png" alt="">
                        </a>
                        <div>
                            <h3>Joint Life Endowment Insurance Plan </h3>
                            <strong>FEATURES</strong>
                            <p>Min Sum Assured: 30,000 Taka</p>
                            <p>Min Premium : TK.  1,329 yearly  </p>
                            <strong>BENEFITS</strong>
                            <P>Maturity Benefit</P>
                            <P>Death Benefit</P>
                            <P>Tax Rebate</P>
                            {{ link_to("productPlan/Bangla", "Read More", "type" : "button", "class": "btn btn-success") }}

                        </div>
                    </div>
                </li>
                <li>
                    <div class="product-card">
                        <a>
                            <img src="/filic_phalcon/images/popular_product/popular-product-02.png" alt="">
                        </a>
                        <div>
                            <h3>Monthly Savings Plan (MSP)</h3>
                            <strong>FEATURES</strong>
                            <p>Min Sum Assured: 12,000 Taka</p>
                            <p>Min Premium : TK. 300 monthly  </p>
                            <strong>BENEFITS</strong>
                            <P>Maturity Benefit</P>
                            <P>Death Benefit</P>
                            <P>Tax Rebate</P>
                            {{ link_to("productPlan/Bangla", "Read More", "type" : "button", "class": "btn btn-success") }}
                        </div>
                    </div>
                </li>
                <li>
                    <div class="product-card">
                        <a>
                            <img src="/filic_phalcon/images/popular_product/popular-product-03.png" alt="">
                        </a>
                        <div>
                            <h3>Four Payment Endowment Assurance Plan</h3>
                            <strong>FEATURES</strong>
                            <p>Min Sum Assured: 30,000 Taka</p>
                            <p>Min Premium : TK. 1,476 yearly </p>
                            <strong>BENEFITS</strong>
                            <P>Maturity Benefit</P>
                            <P>Death Benefit</P>
                            <P>Tax Rebate</P>
                            <button type="button" class="btn btn-success">Read More</button>
                        </div>
                    </div>
                </li>
            </ul>
        </div>
    </div>
    <div class="about-us row row-padding">
        <div class="panel bg-color-pine-green">
            <div class="panel-heading">
                <h4 style="text-align: center;">About Us</h4>
            </div>
            <div class="col-md-12 col-sm-12 col-xs-12 award">
                <div class="media">
                    <a class="media-left" href="#">
                        {{ image("images/award/fareast-tower.jpg", "alt": "tower", "class" : "media-object") }}
                    </a>
                    <div class="media-body">
                        <p>A leading third generation company in the insurance sector, Fareast Islami Life Insurance Comapny Limited started its journey on May 29, 2000. By the passing of time the company has consolidated its strength manifold through extending its business rapidly while ensuring sustanable growth. The company has been rendering life insurance business and services through its 23 Divisional Offices, 103 Service Center Offices, 252 Zonal Offices and 635 Premium collection centers  throughout Bangladesh.</p>
                        <p>At present the authorized capital of the company is taka 1000 million and paid up capital is taka 747.42 million. As on 31 December 2017 total number of shareholders were 8,307 and round the year the company has held the position at CSE 30 Index of the Chittagong Stock Exchange Limited. The shares of the company are traded both in Dhaka and Chittagong Stock Exchanges Limited in the catagory "A" from the beginning. The total market value of the company's shares is taka 4596.69 million as on 31 December 2017.</p>
                        <p>Financial performance of the company is very strong and positive. Total assets of the company as at 31 December 2017 stood at taka 42,397.01 million and life fund taka 33,447.46 million.</p>
                    </div>
                </div>
            </div>
        </div>
    </div> <!-- End achement -->
</div><!-- End Left content -->
<div id= "right-content" class="col-md-4 col-xs-12">
    <div id="care">
        <div class="row">
            {#<div class="col-xs-6 col-md-6">
                <div class="thumbnail">
                    {{ image("images/Directors/Chairmain sir.jpg", "alt": "Nazrul Islam") }}
                </div>
            </div>#}
            <div class="col-xs-12 col-md-12">
                <div class="thumbnail">
                    {{ image("images/Directors/Chairman_sir.jpg", "alt": "Nazrul Islam") }}
                </div>
            </div>
            <div class="col-lg-12 col-sm-12 col-md-12">
                <div class="btn-pref btn-group btn-group-justified btn-group-lg" role="group" aria-label="...">
                    <div class="btn-group" role="group">
                        <button type="button" id="founder" class="btn btn-filic" href="#tab1" data-toggle="tab"><span>Md Nazrul Islam</span>
                            <div class="hidden-xs">Chairman</div>
                        </button>
                    </div>
                    {#<div class="btn-group" role="group">
                        <button type="button" id="chairman" class="btn btn-default" href="#tab2" data-toggle="tab"><span>Md Nazrul Islam</span>
                            <div class="hidden-xs">Chairman</div>
                        </button>
                    </div>#}
                </div>
                <div class="well">
                    <div class="tab-content">
                        <div class="tab-pane fade in active" id="tab1">
                            <p>Mr. Md. Nazrul Islam, one of the fame names in Business sector across the world. After graduation he engaged in business and for the last 26 years he established a good number of Industries, Financial institutes, Bank, Insurance Company.</p>
                            <div class="pull-right">
                                <a href="{{ url('weAre/profile/1')  }}" title="Read more" class="read-more" >Read more <i class="fa fa-angle-double-right ml-2"></i></a>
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
    <div id="claim" class="row margin-top">
        <div class="col-xs-12 col-sm-12 col-md-12">
            <a href={{ url('media/claimPending') }}>
                {{ image("images/common/claim_pending.png","class": "img-responsive img-box img-thumbnail") }}
            </a>
        </div>
    </div>
    <div id="claim" class="row margin-top">
        <div class="col-xs-12 col-sm-12 col-md-12">
            <a href={{ url('services/sampleDeed') }}>
                {{ image("images/common/policy_deed.png","class": "img-responsive img-box img-thumbnail") }}
            </a>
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
                    <a href="{{ url('media')  }}" title="Read more" class="read-more" >Read more <i class="fa fa-angle-double-right ml-2"></i></a>
                </div>
            </div>
        </div><!-- /.col-sm-4 -->
    </div><!-- End news , .row -->
    <div class="notice-box">
        <div class="row">
            <div class="col-md-12">
                <div class="panel panel-default">
                    <div class="panel-heading"> <span class="glyphicon glyphicon-list-alt"></span><b>Notice Board</b></div>
                    <div class="panel-body">
                        <div class="row">
                            <div class="col-xs-12">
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
    <div class="winner">
        <h3> Awards & Recognition</h3>
        <hr class="colorgreen">
        <div class="row">
            <div class="col-md-8 col-md-offset-2">
                <div class="carousel slide" id="fade-quote-carousel" data-ride="carousel" data-interval="3000">
                    <!-- Carousel indicators -->
                    <ol class="carousel-indicators">
                        <li data-target="#fade-quote-carousel" data-slide-to="0" class="active"></li>
                        <li data-target="#fade-quote-carousel" data-slide-to="1"></li>
                        <li data-target="#fade-quote-carousel" data-slide-to="2"></li>
                        <li data-target="#fade-quote-carousel" data-slide-to="3"></li>
                    </ol>
                    <!-- Carousel items -->
                    <div class="carousel-inner">
                        <div class="active item">
                            <div class="profile-circle" style="background-image:url(images/award/bizz_2017.png)">
                            </div>
                            <blockquote>
                                <p>BIZZ Award 2017</p>
                            </blockquote>
                        </div>
                        <div class="item">
                            <div class="profile-circle" style="background-image:url(images/award/bizz_2016.png)">
                            </div>
                            <blockquote>
                                <p>BIZZ Award 2016</p>
                            </blockquote>
                        </div>
                        <div class="item">
                            <div class="profile-circle" style="background-image:url(images/award/bizz_2015.png)">
                            </div>
                            <blockquote>
                                <p>BIZZ Award 2015</p>
                            </blockquote>
                        </div>
                        <div class="item">
                            <div class="profile-circle" style="background-image:url(images/award/bizz_2014.png)">
                            </div>
                            <blockquote>
                                <p>BIZZ Award 2014</p>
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
    .news-item tr td a {color: #404040 ; text-decoration: none;}
    .news-item tr td a:hover {color: #008000}
    #myCarousel .carousel-indicators li {background-color: #008000}

    /* Cards */
    .posts-box {
        max-width: 760px;
        margin: 0 auto;
        padding: 5px 5px;
        text-align: center;
        list-style: none;
    }

    .posts-box li {
        display: inline-block;
        width: 245px;
        max-width: 100%;
        padding: 10px;
        vertical-align: top;
    }

    .product-card {
        text-align: center;
        border-radius: 2px;
        background: #FFFFFF;
        box-shadow:
            0 2px 4px rgba(0,0,0,0.10),
            0 1px 2px rgba(0,0,0,0.22);
    }

    .product-card img {
        display: block;
        width: 100%;
    }

    .product-card div {
        padding: 16px 20px;
        border-bottom: 1px solid #EEEEEE;
    }

    .product-card div h3 {
        margin: 8px 0;
        font-size: 1.1em;
        color: #009471;
    }

    .product-card div p {
        margin: 8px 0;
        font-size: .9em;
    }

    .btn-success {
        font-family: Raleway-SemiBold;
        font-size: 13px;
        color: rgba(103, 192, 103, 0.75);
        letter-spacing: 1px;
        line-height: 15px;
        border: 2px solid rgba(103, 192, 103, 0.75);
        border-radius: 40px;
        background: transparent;
        transition: all 0.3s ease 0s;
    }

    .btn-success:hover {
        color: #FFF;
        background: rgb(103, 192, 103, 0.75);
        border: 2px solid rgb(103, 192, 103, 0.75);
    }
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