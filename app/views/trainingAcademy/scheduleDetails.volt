<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <h2>{{ schedule.title|e }}</h2>
                <h5>Training date: {{ schedule.training_date }}</h5>
                <hr class="colorgraph">
                <p>{{ schedule.description }}</p>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/trainingSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>
