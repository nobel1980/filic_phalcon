<div class="sidemenu-title">
    <h4>Who We are</h4>
</div>
<div class="sidemenu-area">
    <ul>
        <li><a href="{{ url('weAre/directors')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Board of Directors</a></li>
        <li><a href="{{ url('weAre/managementCommittee')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Management Committee</a></li>
        <li><a href="{{ url('weAre/corporateChronicle')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Corporate Chronicle</a></li>
        <li><a href="{{ url('weAre/corporateInformation')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Corporate Information</a></li>
        <li><a href="{{ url('weAre/allCommittee')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Composition of Committee</a></li>
        <li><a href="{{ url('weAre/departmentIncharge')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Department In-charge</a></li>
        <li><a href="{{ url('weAre/chairmanMessage')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Message from Chairman</a></li>
        <li><a href="{{ url('weAre/ceoMessage')  }}"><i class="fa fa-angle-double-left" aria-hidden="true"></i>Message from CEO</a></li>
    </ul>
</div>
<div id = "news" class="row">
    <div class="col-sm-12 CatNewsList">
        <div class="panel panel-primary">
            <div class="panel-heading"><a href="{{ url('media/index')  }}">News and Events</a></div>
            {% for news in news %}
                <div class="media">
                    <div class="media-left">
                        {#{{ image("files/News/" ~ news.file_name ~ "." ~ news.extension) }}#}
                    </div>
                    <div class="media-body">
                        {{ link_to("media/details/" ~ news.id,  news.title ) }}
                    </div>
                </div>
            {% endfor %}
            <div class="pull-right">
                <a href="{{ url('media')  }}" title="Read more" class="read-more" >Read more <i class="fa fa-angle-double-right ml-2"></i></a>
                {# <a href="#" class=""><img src="images/arrow.png" class="icon">more</a>#}
            </div>
        </div>
    </div><!-- /.col-sm-4 -->
</div><!-- End news , .row -->