<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-8">
                <h1>Corporate Management</h1>
                <hr class="colorgraph">
                <div class="row margin-bottom">
                    {% for incharge in incharge %}
                        <div class="col-md-6 col-sm-6 col-xs-12">
                            <div class="director-card">
                                <div class="director-thumb">
                                    {% if incharge.original_name is empty %}
                                        {{ image("files/Managements/user.jpg") }}
                                    {% else %}
                                        {{ image("files/Incharges/" ~ incharge.file_name ~ "." ~ incharge.extension ,"alt": incharge.name) }}
                                    {% endif %}
                                </div>
                                <div id="incharge{{ incharge.id }}"><h4>{{ incharge.name }}</h4></div>
                                <span>{{ incharge.designation }}</span>
                            </div>
                        </div> <!-- .col-sm-6 -->
                    {% endfor  %}
                </div>  <!-- .row -->
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/weAreSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>
