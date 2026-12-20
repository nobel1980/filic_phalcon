<main class="main-content">
    <div class="container">
        <div id="calculator" style="margin-top:50px;" class="mainbox col-md-6 col-md-offset-3 col-sm-8 col-sm-offset-2">
            <div class="panel panel-info" >
                <div class="panel-heading">
                    <div class="panel-title">Premium Calculator</div>
                </div>
                <div style="padding-top:30px" class="panel-body" >
                    <div style="display:none" id="login-alert" class="alert alert-danger col-sm-12"></div>
                    <form method="POST" role="form" action = "" autocomplete="off" id="prmcalculator" class="form-horizontal" name="prmcalculatorform">
                        <div class="form-group" style="margin-bottom: 25px">
                            <label for="input" class="col-sm-3 control-label">Plan:</label>
                            <div class="col-sm-9">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-list-alt"></i></span>
                                    <?php echo $this->tag->select(array(
                                    "plans",
                                    $plans,
                                    "using" => array("id", "title"),
                                    'useEmpty' => true,
                                    'emptyText' => 'Select one',
                                    'class' => 'form-control',
                                    "required" => "true"
                                    )) ?>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="input" class="col-sm-3 control-label">Age:</label>
                            <div class="col-sm-4">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-user"></i></span>
                                    <input type="number" class="form-control input-sm" id="age">
                                </div>
                                <span class="agealert"></span>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="input" class="col-sm-3 control-label">Policy Term:</label>
                            <div class="col-sm-4">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-time"></i></span>
                                    <select class="form-control input-sm" id= "term" name= "term">
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="input" class="col-sm-3 control-label">Payment Term:</label>
                            <div class="col-sm-4">
                                <div class="input-group">
                                    <span class="input-group-addon"><i class="glyphicon glyphicon-time"></i></span>
                                    <select class="form-control input-sm" id= "mode" name= "mode">
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="input" class="col-sm-3 control-label">Assured:</label>
                            <div class="col-sm-4">
                                <div class="input-group">
                                    <span class="input-group-addon">৳</span>
                                    <input type="number" class="form-control input-sm" id="assured">
                                </div>
                            </div>
                        </div>

                        <div style="margin-top:10px" class="form-group">
                            <!-- Button -->
                            <div class="col-sm-12 controls">
                                {#<a id="btn-login" href="javascript: submitform()" class="btn btn-success">Calculate  </a>#}
                                <input class="btn btn-success" name="submit" type="submit" value="Calculate">
                            </div>
                        </div>
                        <div class="form-group">
                            <div style="border-top: 1px solid#888; padding-top:15px; font-size:85%" >
                            <label for="input" class="col-sm-3 control-label">Premium</label>
                                <div class="col-sm-8">
                                    <div class="input-group">
                                        <span class="input-group-addon">৳</span>
                                        <input type="text" class="form-control" id="premium" disabled  name="total_premium">
                                        <span class="input-group-addon">Taka</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div id="inwords"></div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</main>

<script type="text/javascript">
    var rangeSlider = function(){
        var slider = $('.range-slider'),
                range = $('.range-slider__range'),
                value = $('.range-slider__value');

        slider.each(function(){
            value.each(function(){
                var value = $(this).prev().attr('value');
                $(this).html(value);
            });

            range.on('input', function(){
                $(this).next(value).html(this.value);
            });
        });
    };

    rangeSlider();
</script>