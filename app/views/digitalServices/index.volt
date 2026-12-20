<main class="main-content">
    <div class="container">
        <div class="row">
            <div class="col-md-3">
                <div class="feature"></div>
            </div>
            <div class="col-md-6 policyBox">
                <div class="well">
                    <h4 class ="text-center">Policy Statement</h4>
                    <hr class="colorgraph">
                    <div class="feature">
                        <form method="POST" role="form" action = "" autocomplete="off" id="statement">
                            <div class="form-group row">
                                <label for="id" class="col-sm-4 form-control-label">Policy Number</label>
                                <div class="col-sm-4">
                                    <input type="varchar" class="form-control" name ="id" id = "policyid" placeholder="Policy number">
                                </div>
                                <div class="col-sm-4">
                                    <input type="Submit"value="Submit" class="btn btn-primary">
                                </div>
                            </div> <!--End row -->
                        </form>
                    </div>
                </div>
            </div> <!--End policy box-->
            <div class="col-md-3">
                <div class="feature">
                </div>
            </div>
        </div> <!-- .row -->
        <div id="detail_area" class="row">
            <div class="clearfix" style="float: right; margin-bottom: 5px;"><input class="btn btn-primary" type="button" value="Print" onclick="print_report();"></div>
            {#<button type="button" id="btnPrint" value="Print" class="btn btn-warning">Print</button>#}
            {#{{ link_to("digitalServices/print_statement", "id" : "print_statement",'Print', "class": "btn btn-warning") }}#}
            <div class ="statement-details"></div>
        </div>
    </div>
</main>

{{ javascript_include("js/printThis.js") }}
{{ javascript_include("js/policyStatement.js") }}

<style>
    .row .inline-block > *{display: inline-block; float: none; vertical-align: top;}

    @media only screen and (max-width: 800px) {
        #premium-details table,
        #premium-details thead,
        #premium-details tbody,
        #premium-details th,
        #premium-details td,
        #premium-details tr {
            display: block;
        }

        #premium-details thead tr {
            position: absolute;
            top: -9999px;
            left: -9999px;
        }

        #premium-details tr { border: 1px solid #ccc; }

        #premium-details td {
            /* Behave  like a "row" */
            border: none;
            border-bottom: 1px solid #eee;
            position: relative;
            padding-left: 50%;
            white-space: normal;
            text-align:left;
        }

        #premium-details td:before {
            /* Now like a table header */
            position: absolute;
            /* Top/left values mimic padding */
            top: 6px;
            left: 6px;
            width: 45%;
            padding-right: 10px;
            white-space: nowrap;
            text-align:left;
            font-weight: bold;
        }

        /*
        Label the data
        */
        #premium-details td:before { content: attr(data-title); }
    }
</style>