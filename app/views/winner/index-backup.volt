<main class="main-content">
<div class ="container">
<div class="margin-top row">
<div id= "left-content" class="col-md-8">
    <div class="col-md-12">
        <!-- BEGIN Portlet PORTLET-->
        <div class="portlet">
            <div class="portlet-title">
                <div class="caption caption-green">
                    <i class="glyphicon glyphicon-pushpin"></i>
							<span class="caption-subject bold font-yellow-crusta uppercase">
							Fareast Star</span>
                    <span class="caption-helper">Team to inspire...</span>
                </div>
                <ul class="nav nav-tabs">
                    <li>
                        <a href="#portlet_tab3" data-toggle="tab">
                            National Tour  </a>
                    </li>
                    <li>
                        <a href="#portlet_tab2" data-toggle="tab">
                            Foreign Tour </a>
                    </li>
                    <li class="active">
                        <a href="#portlet_tab1" data-toggle="tab">
                            Hajj Winners</a>
                    </li>
                </ul>
            </div>
            <div class="portlet-body">
                <div class="tab-content">
                    <div class="tab-pane active" id="portlet_tab1">
                        <h4>Hajj Tour winners</h4>
                        <div class="row">
                            {{ hajj.description }}
                        </div>
                    </div>
                    <div class="tab-pane" id="portlet_tab2">
                        <h4>Foreign Tour Winners</h4>
                        <h5>Comming soon</h5>
                        </table>
                    </div>
                    <div class="tab-pane" id="portlet_tab3">
                        <h4>National Tour Winners</h4>
                        <h5>Comming soon</h5>
                    </div>
                </div>
            </div>
        </div>
        <!-- END Portlet PORTLET-->
    </div>
</div><!-- End Left content -->
<div id= "right-content" class="col-md-3 col-xs-12">
    {{ partial("layouts/partial/financialSidebar") }}
</div><!-- End right content -->
</div>
</div>
</main>