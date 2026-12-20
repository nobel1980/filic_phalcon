<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-9">
                <div id="print-area" class="row">
                    <div class="col-md-12">
                        {#<div class="clearfix" style="float: right; margin-bottom: 5px;"><input class="btn btn-primary" type="button" value="Print" onclick="print_hospitalList();"></div>#}
                        <h2 id="timeline">List of Hospital for Corporate Health Services</h2>
                        <hr class="colorgraph">
                    </div>
                    <div id="no-more-tables">
                        <table class="col-md-12 table-bordered table-striped table-condensed cf">
                            <thead class="cf">
                            <tr>
                                <th>Name</th>
                                <th>Address</th>
                                <th class="numeric">Discount Rate</th>
                            </tr>
                            </thead>
                            <tbody>
                            {% for hospital in hospitals %}
                            <tr>
                                <td data-title="Name">{{ hospital.name }}</td>
                                <td data-title="Address">{{ hospital.address }}.</td>
                                <td data-title="Discount" class="numeric">{{ hospital.discount }}
                                </td>
                            </tr>
                            {% endfor %}
                            </tbody>
                        </table>
                    </div>
                </div>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/servicesSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>

{{ javascript_include("js/printThis.js") }}
<style>
    @media only screen and (max-width: 800px) {

        /* Force table to not be like tables anymore */
        #no-more-tables table,
        #no-more-tables thead,
        #no-more-tables tbody,
        #no-more-tables th,
        #no-more-tables td,
        #no-more-tables tr {
            display: block;
        }

        /* Hide table headers (but not display: none;, for accessibility) */
        #no-more-tables thead tr {
            position: absolute;
            top: -9999px;
            left: -9999px;
        }

        #no-more-tables thead tr th {background-color: #01984d;}

        #no-more-tables tr { border: 1px solid #01984d; }

        #no-more-tables td {
            /* Behave  like a "row" */
            border: none;
            border-bottom: 1px solid #eee;
            position: relative;
            padding-left: 50%;
            white-space: normal;
            text-align:left;
        }

        #no-more-tables td:before {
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
        #no-more-tables td:before { content: attr(data-title); }
    }
</style>