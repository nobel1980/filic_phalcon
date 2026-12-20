<main class="main-content">
    <div class ="container">
        <div class="row">
            <div class="col-md-12">
                <div class="container">
                    <h2 class="right-line pull-left">Popular Insurance Plan</h2>
                    <div class="btn-group pull-right margin-top">
                        {{ link_to("productPlan/index", 'English', "class": "btn btn-filic") }}
                        {{ link_to("productPlan/bangla", 'বাংলা', "class": "btn btn-default") }}
                    </div>
                </div>
                <hr class="colorgraph">
            </div>
            <div class="col-md-3">
                <section>
                    <div class="panel panel-default">
                        <div id="children" class="panel-body">
                            <div class="thumbnail">
                                {{ image("files/common/Child-Protection.jpg", "alt": "Child insurance", "class" : "alignleft imageborder") }}
                            </div>
                            {#<a href='javascript:void(0);' onclick='product_detail(this);' id="8" data-toggle="modal" data-target="#productDetail"><h3 class="text-center">Child Protection</h3></a>#}
                            <a href="{{ url('productPlan/details/8')  }}"> <h3 class="text-center">Child Protection</h3></a>
                            <h4 class="text-center"><small>Secure child future</small></h4>
                        </div>
                    </div>
                </section>
            </div>
            <div class="col-md-3">
                <section>
                    <div class="panel panel-default">
                        <div id="hajj" class="panel-body">
                            <div class="thumbnail">
                                {{ image("files/common/Hajj-Bima.jpg", "alt": "Hajj insurance", "class" : "alignleft imageborder") }}
                            </div>
                            {#<a href='javascript:void(0);' onclick='product_detail(this);' id="3" data-toggle="modal" data-target="#productDetail"><h3 class="section-title text-center">Hajj Bima</h3></a>#}
                            <a href="{{ url('productPlan/details/3')  }}"><h3 class="section-title text-center">Hajj Bima</h3></a>
                            <h4 class="text-center"><small>Ensure Hajj</small></h4>
                        </div>
                    </div>
                </section>
            </div>
            <div class="col-md-3">
                <section>
                    <div class="panel panel-default">
                        <div id="pension" class="panel-body">
                            <div class="thumbnail">
                                {{ image("files/common/Retirement.jpg", "alt": "Retirement insurance", "class" : "alignleft imageborder") }}
                            </div>
                            {#<a href='javascript:void(0);' onclick='product_detail(this);' id="2" data-toggle="modal" data-target="#productDetail"><h3 class="section-title text-center">Retirement Plan</h3></a>#}
                            <a href="{{ url('productPlan/details/2')  }}"><h3 class="section-title text-center">Retirement Plan</h3></a>
                            <h4 class="text-center"><small>Tension free retirement</small></h4>
                        </div>
                    </div>
                </section>
            </div>
            <div class="col-md-3">
                <section>
                    <div class="panel panel-default">
                        <div id="deposite" class="panel-body">
                            <div class="thumbnail">
                                {{ image("files/common/FDPS.jpg", "alt": "FDPS insurance", "class" : "alignleft imageborder") }}
                            </div>
                            {#<a href='javascript:void(0);' onclick='product_detail(this);' id="11" data-toggle="modal" data-target="#productDetail"><h3 class="section-title text-center">Fixed Deposit</h3></a>#}
                            <a href="{{ url('productPlan/details/11')  }}"><h3 class="section-title text-center">Fixed Deposit</h3></a>
                            <h4 class="text-center"><small>Well planned future</small></h4>
                        </div>
                    </div>
                </section>
            </div>
        </div>
        <div class="row">
            <div class="col-md-6">
                <table class="product">
                    <thead>
                    <tr>
                        <th>EKOK BIMA</th>
                    </tr>
                    </thead>
                    <tbody>
                    {% for ekok in ekok %}
                        <tr>
                            {#<td data-label="name"><a href='javascript:void(0);' onclick='product_detail(this);' id="{{ ekok.id }}" data-toggle="modal" data-target="#productDetail">{{ ekok.title }}</a></td>#}
                            <td data-label="name">{{ link_to("productPlan/details/" ~ ekok.id,  ekok.title ) }}</td>
                        </tr>
                    {% endfor %}
                    </tbody>
                </table>
            </div> <!-- End col-md-6-->
            <div class="col-md-6">
                <table class="product">
                    <thead>
                    <tr>
                        <th>SARBOJONIN BIMA</th>
                    </tr>
                    </thead>
                    <tbody>
                    {% for sb in sb %}
                        <tr>
                            {#<td data-label="name"><a href='javascript:void(0);' onclick='product_detail(this);' id="{{ sb.id }}" data-toggle="modal" data-target="#productDetail">{{ sb.title }}</a></td>#}
                            <td data-label="name">{{ link_to("productPlan/details/" ~ sb.id,  sb.title ) }}</td>
                        </tr>
                    {% endfor %}
                    </tbody>
                </table>

                <table class="product">
                    <thead>
                    <tr>
                        <th>GROUP BIMA</th>
                    </tr>
                    </thead>
                    <tbody>
                    {% for group in group %}
                        <tr>
                            {#<td data-label="name"><a href='javascript:void(0);' onclick='product_detail(this);' id="{{ group.id }}" data-toggle="modal" data-target="#productDetail">{{ group.title }}</a></td>#}
                            <td data-label="name">{{ link_to("productPlan/details/" ~ group.id,  group.title ) }}</td>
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
        <div>
           <div id="modalContent" class="modal-content"></div>
        </div>
    </div>
</div>

<style>
    h2, h4 {color: #01984d;}
    .thumbnail {border: none;}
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