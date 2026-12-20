<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-9">
                <div class="container">
                    <div class="col-md-9">
                        {{ image("images/common/annual-report.png", "alt": "Annual Report", "class": "img-responsive img-box") }}
                        <h1 id="timeline">Annual Reports</h1>
                        <hr class="colorgraph">
                        <table class="table">
                            <tbody>
                            {% for report in report %}
                                <tr>
                                    <td>{{ link_to("financialInformation/reportDetail/" ~ report.id, report.title ) }}</td>
                                    <td>{{ link_to("financialInformation/reportDetail/" ~ report.id,'<img src="/filic_phalcon/images/icon_pdf.png">Download' ) }}</td>
                                </tr>
                            {% endfor %}
                            </tbody>
                        </table>
                    </div>
                </div>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/financialSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>