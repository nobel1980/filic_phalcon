<main class="main-content">
    <div class ="container">
        <div class="row">
            <div class="col-md-12">
                <div class="container">
                    <h2 class="right-line pull-left">জনপ্রিয় বীমাসমূহ</h2>
                    <div class="btn-group pull-right margin-top">
                        {{ link_to("ProductPlan/index", 'English', "class": "btn btn-default") }}
                        {{ link_to("ProductPlan/bangla", 'বাংলা', "class": "btn btn-filic") }}
                    </div>
                </div>
                <hr class="colorgraph">
            </div>
        </div>
        <div class="row">
            <div class="col-md-3">
                <section class="product">
                    <a href='javascript:void(0);' onclick='product_detailbn(this);' id="1" data-toggle="modal" data-target="#productDetail">
                        <div class="panel panel-default ">
                            <div id="children" class="panel-body popular-product">
                                <div class="thumbnail">
                                    {{ image("images/products/01.png", "alt": "মেয়াদী বীমা (মুনাফাসহ)", "class" : "alignleft imageborder") }}
                                </div>
                                <h3 class="text-center">মেয়াদী বীমা (মুনাফাসহ) </h3>
                                <h4 class="text-center"><small>পরিকল্প - ০১</small></h4>
                            </div>
                        </div>
                    </a>
                </section>
            </div>
            <div class="col-md-3">
                <section class="product">
                    <a href='javascript:void(0);' onclick='product_detailbn(this);' id="2" data-toggle="modal" data-target="#productDetail">
                        <div class="panel panel-default ">
                            <div id="hajj" class="panel-body  popular-product">
                                <div class="thumbnail">
                                    {{ image("images/products/02.png", "alt": "পেনশন বীমা (মুনাফাবিহীন)", "class" : "alignleft imageborder") }}
                                </div>
                                <h3 class="section-title text-center">পেনশন বীমা (মুনাফাবিহীন)</h3>
                                <h4 class="text-center"><small>পরিকল্প - ০২</small></h4>
                            </div>
                        </div>
                    </a>
                </section>
            </div>
            <div class="col-md-3">
               <section class="product">
                  <a href='javascript:void(0);' onclick='product_detailbn(this);' id="3" data-toggle="modal" data-target="#productDetail">
                    <div class="panel panel-default ">
                        <div id="pension" class="panel-body popular-product">
                            <div class="thumbnail">
                                {{ image("images/products/03.png", "alt": "হজ্জ্ব বীমা (মুনাফাসহ)", "class" : "alignleft imageborder") }}
                            </div>
                            <h3 class="section-title text-center">হজ্জ্ব বীমা (মুনাফাসহ)</h3>
                            <h4 class="text-center"><small>পরিকল্প - ০৩</small></h4>
                        </div>
                    </div>
                  </a>
                </section>
            </div>
            <div class="col-md-3">
                <section class="product">
                    <a href='javascript:void(0);' onclick='product_detailbn(this);' id="4" data-toggle="modal" data-target="#productDetail">
                        <div class="panel panel-default ">
                            <div id="deposite" class="panel-body popular-product">
                                <div class="thumbnail">
                                    {{ image("images/products/04.png", "alt": "চার কিস্তি বীমা (মুনাফাসহ) ", "class" : "alignleft imageborder") }}
                                </div>
                                <h3 class="section-title text-center">চার কিস্তি বীমা (মুনাফাসহ) </h3>
                                <h4 class="text-center"><small>পরিকল্প - ০৪</small></h4>
                            </div>
                        </div>
                    </a>
                </section>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6">
                <table class="product">
                    <thead>
                    <tr>
                        <th> একক বীমা পরিকল্প</th>
                    </tr>
                    </thead>
                    <tbody>
                    {% for ekok in ekok %}
                        <tr>
                            <td data-label="name"><a href='javascript:void(0);' onclick='product_detailbn(this);' id="{{ ekok.id }}" data-toggle="modal" data-target="#productDetail">{{ ekok.title_bn }}</a></td>
                        </tr>
                    {% endfor %}
                    </tbody>
                </table>
            </div> <!-- End col-md-6-->
            <div class="col-md-6">
                <table class="product">
                    <thead>
                    <tr>
                        <th>সার্বজনীন বীমা পরিকল্প</th>
                    </tr>
                    </thead>
                    <tbody>
                    {% for sb in sb %}
                        <tr>
                            <td data-label="name"><a href='javascript:void(0);' onclick='product_detailbn(this);' id="{{ sb.id }}" data-toggle="modal" data-target="#productDetail">{{ sb.title_bn }}</a></td>
                        </tr>
                    {% endfor %}
                    </tbody>
                </table>

                <table class="product">
                    <thead>
                    <tr>
                        <th> গ্রুপ বিমা  পরিকল্প</th>
                    </tr>
                    </thead>
                    <tbody>
                    {% for group in group %}
                        <tr>
                            <td data-label="name"><a href='javascript:void(0);' onclick='product_detailbn(this);' id="{{ group.id }}" data-toggle="modal" data-target="#productDetail">{{ group.title_bn }}</a></td>
                        </tr>
                    {% endfor %}
                    </tbody>
                </table>
            </div> <!-- End col-md-6-->
        </div>
      </div>
</main>

<!-- Modal all product_detail-->
<div id="productDetail" class="modal fade" role="dialog" data-keyboard="static"  aria-hidden="true" style="display: none">
    <div class="modal-dialog">
        <!-- Modal content-->
        <div id="modalContent" class="modal-content">
        </div>
    </div>
</div>

<style>
    h1, h2, h3,h4, th, p, .product li, .product td, .product a, p, .popular-product h4 small {font-family: kalpurushregular!important; }
    h1,h2, h3, h4 {color: #01984d;}
    p {margin: 0 0 5px;}
    .product .panel {border-radius: 0px;}
    .product .panel-body{padding: 0px;}
    .product .thumbnail {padding: 0px;}
    .product a {text-decoration: none;}
    .product a h3:hover {color: #03C03C;}

    @media screen {
        #printSection {
            display: none;
        }
    }

    @media print {
        body * {
            visibility:hidden;
            width: auto;
            height: auto;
            overflow: visible !important;
        }
        #printSection, #printSection * {
            visibility:visible;
        }
        #printSection {
            position:absolute;
            left:0;
            top:0;
        }
    }
</style>
<script type="text/javascript">
    function modalPrint(){
        document.getElementById('btnPrint').onclick = function () {
            printElement(document.getElementById("printThis"));
        }
    }

    function printElement(elem) {
        var domClone = elem.cloneNode(true);

        var $printSection = document.getElementById("printSection");

        if (!$printSection) {
            var $printSection = document.createElement("div");
            $printSection.id = "printSection";
            document.body.appendChild($printSection);
        }

        $printSection.innerHTML = "";
        $printSection.appendChild(domClone);
        window.print();
    }
</script>