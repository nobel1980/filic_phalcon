<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <ul class="pager">
                    <li class="previous pull-left">
                        {{ link_to("productPlan/bangla", "&larr; Go Back") }}
                    </li>
                </ul>
                <section class="product-details">
                    <div>{{ product.description_bn }}</div>
                </section>
                <div class="margin-top">
                    <p><a href="/filic_phalcon/files/common/Complaince Certificate.pdf"><img src="/filic_phalcon/images/icon_pdf.png" />Download Product Brocheure</a></p>
                </div>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/weAreSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>
<style>
    h1, h2, h3,h4, th, p, .product-details li, .product-details td, .product-details a, p {font-family: kalpurushregular!important; }
    h1,h2, h3, h4 {color: #01984d;}
    table tbody tr td {padding: 5px 10px;}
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