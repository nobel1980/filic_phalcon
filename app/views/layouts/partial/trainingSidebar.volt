<div class="sidemenu-title">
    <h4> Training Information</h4>
</div>
<div class="sidemenu-area">
    <ul>
        <li><a href="{{ url('trainingAcademy/trainingCouncil') }}">{{ image("images/arrow-right.png") }}Academic Council</a></li>
        <li><a href="{{ url('trainingAcademy/trainingCourses') }}">{{ image("images/arrow-right.png") }}Training Courses</a></li>
        <li><a href="{{ url('trainingAcademy/index') }}">{{ image("images/arrow-right.png") }}Training Schedule</a></li>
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