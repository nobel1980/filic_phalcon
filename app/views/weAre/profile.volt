<main class="main-content">
    <div class ="container">
        <div class="margin-top row margin-bottom">
            <div id= "left-content" class="col-md-8">
                <h4>{{ profile.name|e }}, {{ profile.designation }}</h4>
                <hr class="colorgraph">
                <div class="thumbnail" style="border: none;">
                    {{ image("files/Directors/" ~ profile.file_name ~ "." ~ profile.extension, "class": "img-responsive img-box img-thumbnail") }}
                </div>

                <br>
                <p>{{ profile.profile }}</p>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/weAreSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>

<style>
    p {margin: 0 0 5px;}
</style>