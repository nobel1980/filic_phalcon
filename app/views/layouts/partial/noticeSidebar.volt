<div class="sidemenu-title">
    <h4> Notice & Others</h4>
</div>
<div class="sidemenu-area">
    <ul>
        <li><a href="{{ url('media/sebaBox')  }}">{{ image("images/arrow-right.png") }}জাতীয় শুদ্ধাচার কৌশল</a></li>
        <li><a href="{{ url('tenders/index')  }}">{{ image("images/arrow-right.png") }}Tender Notice</a></li>
        <li><a href="{{ url('media/lifeBarta')  }}">{{ image("images/arrow-right.png") }}Life Barta</a></li>
        <li><a href="{{ url('media/formDownload')  }}">{{ image("images/arrow-right.png") }}Form Download</a></li>
        <li><a href="https://node02.facesharedasia1.com:2096">{{ image("images/arrow-right.png") }}Webmail Login</a></li>
    </ul>
</div>
<div id = "news" class="row">
    <div class="col-sm-12 CatNewsList">
        <div class="panel panel-primary">
            <div class="panel-heading"><a href="{{ url('media/index')  }}">News and Events</a></div>
            {% for news in news %}
                <div class="media">
                    <div class="media-left">
                    </div>
                    <div class="media-body">
                        {{ link_to("media/details/" ~ news.id,  news.title ) }}
                    </div>
                </div>
            {% endfor %}
            <div class="pull-right">
                <a href="{{ url('media')  }}">{{ image("images/arrow.png", "class":"icon") }} more</a>
            </div>
        </div>
    </div><!-- /.col-sm-4 -->
</div><!-- End news , .row -->