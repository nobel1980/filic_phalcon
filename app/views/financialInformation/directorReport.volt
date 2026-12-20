<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                {{ image("images/common/director-report.png", "alt": "Director Report", "class": "img-responsive img-box") }}
                <h1>{{ directorRpt.title|e }}</h1>
                <hr class="colorgraph">
                {{ directorRpt.description }}
                {{ link_to("files/common/Directors-Report.pdf", "Director's Report download") }}
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/financialSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>