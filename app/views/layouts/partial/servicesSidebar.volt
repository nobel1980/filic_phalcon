<div class="sidemenu-title">
    <h4> General Information</h4>
</div>
<div class="sidemenu-area">
    <ul>
        <li><a href="{{ url('services/hospitals')  }}">{{ image("images/arrow-right.png") }} Network Hospitals</a></li>
        <li><a href="{{ url('services/transfer')  }}">{{ image("images/arrow-right.png") }}Policy Transfer & Update</a></li>
        <li><a href="{{ url('services/surrenderMaturity')  }}">{{ image("images/arrow-right.png") }}Surrender & Maturity</a></li>
        <li><a href="{{ url('claimSettlement/rules')  }}">{{ image("images/arrow-right.png") }}Claim Settlement Rules</a></li>
        <li><a href="{{ url('claimSettlement/claimInformation')  }}">{{ image("images/arrow-right.png") }}Claim News</a></li>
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