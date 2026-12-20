<main class="main-content">
    <div class ="container">
        <div class="margin-top row">
            <div id= "left-content" class="col-md-9">
                <div class="row">
                    <div class="col-md-12">
                        <h2 id="timeline">Network Hospitals for Corporate Health Services</h2>
                        <hr class="colorgraph">
                        <div class="panel-group" id="accordion" role="tablist" aria-multiselectable="true">
                            {% for hospital in hospitals %}
                               {% if hospital.id == 1 %}
                                <div class="panel panel-default">
                                    <div class="panel-heading" role="tab" id={{"heading" ~hospital.id }} >
                                        <h4 class="panel-title">
                                            <a role="button" data-toggle="collapse" data-parent="#accordion" href={{ "#collapse-" ~hospital.id }} aria-expanded="true" aria-controls={{ "collapse" ~hospital.id }}>
                                                {{ hospital.name }}
                                                <p>{{ hospital.address }}</p>
                                            </a>
                                        </h4>
                                    </div>
                                    <div id={{ "collapse-" ~hospital.id }} class="panel-collapse collapse in" role="tabpanel" aria-labelledby={{"heading" ~hospital.id }}>
                                        <div class="panel-body">
                                            {% set discount = hospital.discount %}
                                            <?php
                                            $bits = explode("\n", $discount);
                                            $newstring = '<ul class="list-group">';
                                            foreach($bits as $bit)
                                            {
                                            $newstring .= '<li>' . $bit . "</li>";
                                            }
                                            $newstring .= "</ul>";
                                            echo $newstring;
                                            ?>
                                        </div>
                                    </div>
                                </div>
                               {% else %}
                                   <div class="panel panel-default">
                                       <div class="panel-heading" role="tab" id="headingTwo">
                                           <h4 class="panel-title">
                                               <a class="collapsed" role="button" data-toggle="collapse" data-parent="#accordion" href={{ "#collapse-" ~hospital.id }} aria-expanded="false" aria-controls={{ "collapse" ~hospital.id }}>
                                                   {{ hospital.name }}
                                                   <p>{{ hospital.address }}</p>
                                               </a>
                                           </h4>
                                       </div>
                                       <div id={{ "collapse-" ~hospital.id }} class="panel-collapse collapse" role="tabpanel" aria-labelledby={{"heading" ~hospital.id }}>
                                           <div class="panel-body">
                                               {% set discount = hospital.discount %}
                                               <?php
                                            $bits = explode("\n", $discount);
                                            $newstring = '<ul class="list-group">';
                                               foreach($bits as $bit)
                                               {
                                               $newstring .= '<li>' . $bit . "</li>";
                                               }
                                               $newstring .= "</ul>";
                                               echo $newstring;
                                               ?>
                                           </div>
                                       </div>
                                   </div>
                               {% endif %}
                            {% endfor %}
                        </div>
                    </div>
                </div>
            </div><!-- End Left content -->
            <div id= "right-content" class="col-md-3 col-xs-12">
                {{ partial("layouts/partial/servicesSidebar") }}
            </div><!-- End right content -->
        </div>
    </div>
</main>

{{ javascript_include("js/printThis.js") }}
<style>
    a:hover, a:focus{
        text-decoration: none;
        outline: none;
    }
    #accordion .panel{
        border: none;
        box-shadow: none;
        border-radius: 0;
        margin-bottom: 15px;
    }
    #accordion .panel-heading{
        padding: 0;
        border-radius:0;
        border: none;
    }
    #accordion .panel-title a{
        display: block;
        padding: 14px 30px 14px 70px;
        font-size: 16px;
        font-weight: bold;
        color: #fff;
        background: #03C03C;
        position: relative;
        overflow: hidden;
        transition: all 0.5s ease 0s;
    }
    #accordion .panel-title a p{font-size: 12px; font-weight: normal; margin-bottom: 0px;}
    #accordion .panel-title a.collapsed{
        background: #f8f8f8;
        color: #1e4276;
    }
    #accordion .panel-title a.collapsed:hover{
        color: #03C03C;
    }
    #accordion .panel-title a:before{
        content: "";
        width: 55px;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.1);
        position: absolute;
        top: 0;
        left: -13px;
        transform: skewX(-25deg);
        transition: all 0.5s ease 0s;
    }
    #accordion .panel-title a.collapsed:hover:before{
        background: #01984d;
    }
    #accordion .panel-title a:after{
        content: "\f047";
        font-family: FontAwesome;
        position: absolute;
        left: 10px;
        top: 50%;
        color: #fff;
        transform: translateY(-50%);
    }
    #accordion .panel-title a.collapsed:after{
        color: #9f9f9f;
    }
    #accordion .panel-title a.collapsed:hover:after{
        color: #fff;
    }
    #accordion .panel-body{
        font-size: 14px;
        color: #5a3245;
        line-height: 25px;
        padding: 20px 15px 20px 40px;
        position: relative;
        border: none;
        transition: all 0.5s ease 0s;
    }
    #accordion .panel-body:before{
        content: "";
        width: 5px;
        height: 40px;
        background: #03C03C;
        position: absolute;
        top: 30px;
        left: 0;
    }
    #accordion .panel-body p{
        margin-bottom: 0;
    }
</style>