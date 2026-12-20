{{ stylesheet_link('css/bootstrap.min.css') }}
{{ stylesheet_link('css/style.css') }}
{{ stylesheet_link('css/font-kalpurush.css') }}
{{ stylesheet_link('css/meganizr.css') }}
{{ stylesheet_link('css/pages.css') }}

<script
        src="https://code.jquery.com/jquery-2.2.4.min.js"
        integrity="sha256-BbhdlvQf/xTY9gja0Dq3HiwQF8LaCRTXxZKRutelT44="
        crossorigin="anonymous"></script>
{{ javascript_include("js//bootstrap.min.js") }}

<header class="site-header">
    <div class="top-header">
        <!-- <div class="top-header sticky fixed"> -->
        <div class="container">
            <a href="{{ url('index') }}"id="branding">{{ image("images/filic-logo.png", "class":"logo","alt": "Fareast") }}
                <div class="logo-text">
                    <h1 class="site-title bangla text-nowrap">ফারইষ্ট ইসলামী লাইফ ইন্স্যুরেন্স কোম্পানী লিমিটেড</h1>
                    <h1 class="site-title bangla text-nowrap">فارإيست إسلامي لايف إنشيورنس كمباني ليميتد</h1>
                    <h1 class="site-title english text-nowrap">Fareast Islami Life Insurance Company Ltd</h1>
                    <small class="description">Based on Islami Shariah</small>
                </div>
            </a><!-- #branding -->
            <div class="right-section pull-right">
                <div class="phone">{{ image("images/phone.png", "alt": "phone", "class": "icon") }}<strong>   Helpline: 09613000123</strong></div>
                <br/>
                <div class="social-links pull-right">
                    <a href="https://www.facebook.com/FareastIslamiLife" class="socials">{{ image("images/facebook.png", "alt": "facebook", "class": "icon") }}</a>
                    <a href="https://www.twitter.com/fareast_life" class="socials">{{ image("images/twitter.png", "alt": "twitter", "class": "icon") }}</a>
                    <a href="https://www.youtube.com/FareastIslamiLife" class="socials">{{ image("images/youtube.png", "alt": "Youtube", "class": "icon") }}</a>
                    <a href="https://plus.google.com/+fareastislamilife" class="socials">{{ image("images/google-plus.png", "alt": "google-plus", "class": "icon") }}</a>
                </div>
            </div>
        </div> <!-- .container -->
    </div> <!-- .top-header -->
    <div class="main-navigation mzr-class ">
        <div class="container"> <!-- Meganizr Menu HTML -->
            <div class="row mob-nav-row" style="display: none;">
                <a href="#" class="nav-toggle"><i class="fa fa-bars"></i></a>
            </div> <!-- Mobile navigation end-->
            <ul class="meganizr mzr-slide mzr-responsive">
                <!-- Home -->
                <li class="col4">{{ link_to('index', 'Home') }}</li>
                <!-- end Home -->
                <!-- DropDown -->
                <li class="mzr-drop mzr-levels col1">
                    {{ link_to('WeAre/index', 'Who We Are') }}
                    <ul>
                        <li>{{ link_to('WeAre/directors', 'Board of Directors') }}</li>
                        <li>{{ link_to('WeAre/managementCommittee', 'Management Committee') }}</li>
                        <li>{{ link_to('WeAre/departmentIncharge', 'Corporate Management') }}</li>
                        <li>{{ link_to('WeAre/corporateChronicle', 'Corporate Chronicle') }}</li>
                        <li>{{ link_to('WeAre/corporateInformation', 'Corporate information') }}</li>
                        <li>{{ link_to('WeAre/allCommittee', 'Composition of Committee') }}</li>
                        <li>{{ link_to('WeAre/chairmanMessage', 'Message from Chairman') }}</li>
                        <li>{{ link_to('WeAre/ceoMessage', 'Message from CEO') }}</li>
                    </ul>
                </li>
                <!-- end DropDown -->
                <li class="mzr-drop col2">
                    {{ link_to('productPlan', 'Products') }}

                    <ul>
                        <li>{{ link_to('productPlan/index', 'Product English') }}</li>
                        <li>{{ link_to('productPlan/Bangla', 'প্রোডাক্ট বাংলা') }}</li>
                    </ul>
                </li>
                <li class="mzr-drop col3">
                    {{ link_to('financialInformation', 'Financial Information') }}
                    <ul>
                        <li>{{ link_to('financialInformation/index', 'Shareholding Structure') }}</li>
                        <li>{{ link_to('financialInformation/valueAddStatement', 'Value Added Statement') }}</li>
                        <li>{{ link_to('financialInformation/financialStatement', 'Financial Statement') }}</li>
                        <li>{{ link_to('financialInformation/annualReports', 'Annual Reports') }}</li>
                        <li>{{ link_to('financialInformation/complainceCertificate', 'Complaince Certificate') }}</li>
                        <li>{{ link_to('financialInformation/complainceReport', 'Complaince Report') }}</li>
                        <li>{{ link_to('financialInformation/directorReport', "Director's Report") }}</li>
                    </ul>
                </li>
                <li class="mzr-drop col6">
                    {{ link_to('digitalServices', 'Digital Services') }}
                    <ul>
                        <li>{{ link_to('digitalServices', 'Online Statement') }}</li>
                        <li>{{ link_to('digitalServices/epayment', 'Online Payment') }}</li>
                        <li>{{ link_to('digitalServices/calculator', 'Premium Calculator') }}</li>
                        <li>{{ link_to('digitalServices/sms', 'Mobile SMS') }}</li>
                        <li>{{ link_to('digitalServices/activities', 'Digital Activities') }}</li>
                    </ul>
                </li>
                <!-- No Dropdown Link -->
                <li class="mzr-drop col7">
                    {{ link_to('officeInformation', 'Office Information') }}
                    <ul>
                        <li>{{ link_to('officeInformation/locationwise', 'Location Wise') }}</li>
                        <li>{{ link_to('officeInformation/index', 'Office Wise') }}</li>
                        <li>{{ link_to('officeInformation/branchOffice', 'Branch Office') }}</li>
                        <li>{{ link_to('officeInformation/locator', 'Map') }}</li>
                    </ul>
                </li>
                <li class="mzr-drop col1">
                    {{ link_to('winner', 'Fareast Star') }}
                </li>
                <li class="col7">{{ link_to('careers', 'Careers') }} </li>
                <li class="col5">{{ link_to('contacts', 'Contact Us') }}</li>
                <!-- end No Dropdown Link -->
            </ul>
            <!-- end Meganizr Menu HTML -->
        </div>
    </div>
</header> <!-- .site-header -->

<div class="container main-container">
    {{ content() }}
</div>
{{ partial("layouts/partial/footer") }}
{{ javascript_include("js/filic.js") }}
