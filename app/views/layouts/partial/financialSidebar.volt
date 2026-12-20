<div class="sidemenu-title">
    <h4>Financial Information</h4>
</div>
<div class="sidemenu-area">
    <ul>
        <li><a href="{{ url('financialInformation/index')  }}">{{ image("images/arrow-right.png" ,"alt": "") }}Shareholding Structure</a></li>
        <li><a href="{{ url('financialInformation/valueAddStatement')  }}">{{ image("images/arrow-right.png","alt": "") }}Value Added Statement</a></li>
        <li><a href="{{ url('financialInformation/financialStatement')  }}">{{ image("images/arrow-right.png","alt": "") }}Financial Statements</a></li>
        <li><a href="{{ url('financialInformation/annualReports')  }}">{{ image("images/arrow-right.png","alt": "") }}Annual Reports</a></li>
        <li><a href="{{ url('financialInformation/complainceCertificate')  }}">{{ image("images/arrow-right.png","alt": "") }}Complaince Certificate</a></li>
        <li><a href="{{ url('financialInformation/complainceReport')  }}">{{ image("images/arrow-right.png","alt": "") }}Complaince Report</a></li>
        <li><a href="{{ url('financialInformation/directorReport')  }}">{{ image("images/arrow-right.png","alt": "") }}Director's Report</a></li>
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
                <a href="{{ url('media')  }}">{{ image("images/arrow.png","alt": "...", "class":"icon") }} more</a>
                {# <a href="#" class=""><img src="images/arrow.png" class="icon">more</a>#}
            </div>
        </div>
    </div><!-- /.col-sm-4 -->
</div><!-- End news , .row -->