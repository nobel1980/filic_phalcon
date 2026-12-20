
<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <h2>News and Events</h2>
            <hr class="colorgraph">
            <div id= "left-content" class="col-md-12">
                {% for news in page.items %}
                    <div class="col-md-6">
                        <div class="row news-box">
                            <div class="col-xs-12 col-sm-4 col-md-4">
                                <a href="#">
                                    {{ image("files/News/" ~ news.file_name ~ "." ~ news.extension, "class": "img-responsive img-box img-thumbnail") }}
                                </a>

                            </div>
                            <div class="col-xs-12 col-sm-8 col-md-8">
                                {% set news_date =  news.news_date %}
                                <span class="glyphicon glyphicon-calendar"> <?php echo date("jS F, Y", strtotime($news_date)); ?></span>
                                <h4> {{ link_to("media/details/" ~ news.id,  news.title ) }}</h4>
                            </div>
                        </div>
                        <hr>
                    </div>
                {% if loop.last %}
                <div class="clearfix"></div>
                <div class="page-nation">
                    <ul class="pagination pagination-large">
                        <li>{{ link_to("media/index", 'First') }}</li>
                        <li>{{ link_to("media/index?page=" ~ page.before, 'Previous') }}</li>
                        <li>{{ link_to("media/index?page=" ~ page.next, 'Next') }}</li>
                        <li>{{ link_to("media/index?page=" ~ page.last, 'Last') }}</li>
                        <li class="disabled"><span>{{ page.current }}/{{ page.total_pages }}</span></li>
                    </ul>
                </div>
                {% endif %}
                {% else %}
                    No news are recorded
                {% endfor %}
            </div><!-- End Left content -->
        </div>
    </div>
</main>
<style>
    h2 {color: #01984d;}
    h4 a { color: #333; }
    h4 a:hover { color: #01984d; text-decoration: none; }
    hr {border-top: 1px solid #499b4c;}
    .label-success {
        background-color: #2ecc71;
    }
    .pagination > li > a,.pagination > .disabled > span{color:#01984d;;}
    @media screen and (min-width: 640px) {
        .news-box {
            height: 90px; }
    }
</style>