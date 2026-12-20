<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <h4>{{ media.title|e }}</h4>
                <hr class="colorgraph">
                {{ image("files/News/" ~ media.file_name ~ "." ~ media.extension, "class": "img-responsive img-box img-thumbnail") }}
                <br>
                <p>{{ media.description }}</p>
                {% set news_date =  media.news_date %}
                <p>Published Date: <?php echo date("jS F, Y", strtotime($news_date)); ?> </p>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/weAreSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>

<style>
    h4, p {font-family: kalpurushregular!important; }
    h1,h2, h3,h4{color: #009471;}
    p {margin: 0 0 5px;}
</style>