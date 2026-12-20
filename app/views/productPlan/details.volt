<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <ul class="pager">
                    <li class="previous pull-left">
                        {{ link_to("productPlan", "&larr; Go Back") }}
                    </li>
                </ul>
                <div>{{ product.description }}</div>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/weAreSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>
<style>
    h2, h4 {color: #01984d;}
    .thumbnail {border: none;}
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