<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datetimepicker/4.17.47/css/bootstrap-datetimepicker.min.css" rel="stylesheet">
{{ javascript_include('js/moment.js') }}
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datetimepicker/4.17.47/js/bootstrap-datetimepicker.min.js"></script>

{#{{ stylesheet_link('css/bootstrap-timepicker.min.css') }}
{{ javascript_include('js/bootstrap-timepicker.min.js') }}#}

<main class="main-content">
    <div id="calculator" style="margin-top:50px;" class="mainbox col-md-6 col-md-offset-3 col-sm-8 col-sm-offset-2">
        <div class="panel panel-info" >
            <div class="panel-heading">
                <div class="panel-title">Premium Calculator</div>
            </div>
            <div style="padding-top:30px" class="panel-body" >
                <form method="POST" role="form" action = "" autocomplete="off" id="prmcalculator" class="form-horizontal" name="prmcalculatorform">
                    <div class="form-group">
                        <label for="input" class="col-sm-3 control-label">Date of Birth:</label>
                        <div class="col-sm-6">
                            <div class="input-group date" id='datepicker-dob'>
                                <span class="input-group-addon"><i class="glyphicon glyphicon-user"></i></span>
                                <input data-date-format="MM/DD/YYYY" type="text" class="form-control" id="holder-dob" name="holder-dob">
                                <span class="input-group-btn">
                                    <button id ="cal-age" class="btn btn-success" type="button">Age</button>
                               </span>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="input" class="col-sm-3 control-label">Age</label>
                        <div class="col-sm-4">
                            <div class="input-group">
                                <input type="text" class="form-control" id="age" disabled  name="age">
                                <span class="input-group-addon">Year's</span>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="input" class="col-sm-3 control-label">Plan:</label>
                        <div class="col-sm-9">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-list-alt"></i></span>
                                <select class="form-control input" id= "plans" name= "plans" required ="true" emptyText ="Select one">
                                    <option value="">Select Plan</option>
                                </select>
                                {#<span class="input-group-btn">
                                    <button id ="view-product-details" class="btn" type="button"><i class='glyphicon glyphicon-modal-window'></i></button>
                               </span>#}
                            </div>
                        </div>
                    </div>

                    <div id="child-age-area"></div>
                    <div class="form-group">
                        <label for="input" class="col-sm-3 control-label">Policy Term:</label>
                        <div class="col-sm-4">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-time"></i></span>
                                <select class="form-control input" id= "term" name= "term">
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="input" class="col-sm-3 control-label">Payment Mode:</label>
                        <div class="col-sm-4">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-time"></i></span>
                                <select class="form-control input" id= "mode" name= "mode">
                                    <option>Yearly</option>
                                    {#<option>Half Yearly</option>
                                    <option>Monthly</option>
                                    <option>Single</option>#}
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="input" class="col-sm-3 control-label">Assured:</label>
                        <div class="col-sm-4">
                            <div class="input-group">
                                <span class="input-group-addon">৳</span>
                                <input type="number" class="form-control input" id="assured" value="1000" step="1000">
                            </div>
                        </div>
                    </div>

                    <div style="margin-top:10px" class="form-group">
                        <!-- Button -->
                        <div class="col-sm-12 controls">
                            {#<a id="btn-login" href="javascript: submitform()" class="btn btn-success">Calculate  </a>#}
                            {#<input class="btn btn-success" name="submit" type="submit" value="Calculate">#}
                            <button type="submit" class="btn btn-success" name="submit">
                                <i class="glyphicon glyphicon-refresh"></i> Calculate
                            </button>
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
</main>

{{ javascript_include("js/PremiumCalculator.js") }}
<style>
    /*#calculator .input-group-addon, .form-control, .panel-filic {border: 1px solid #00A806;} */
    #calculator .input-group-addon, .form-control {border: 1px solid #5cb85c;}
    #calculator .panel-info > .panel-heading {color:#fff; background-color: #5cb85c; border-color: #5cb85c;}
    #calculator .panel-info {border-color: #5cb85c;}
</style>

<script type="text/javascript">
    $(function () {
        $('#datepicker-dob').datetimepicker({
            defaultDate: "01/1/2001"
        });
    });
    $(document).ready(function(){
        $('#holder-dob').datetimepicker({
            //pickTime: false
            format: 'mm/dd/yyyy'
        });

        $("#cal-age").click(function(){

            var dob = new Date(document.getElementById('holder-dob').value);
            var age = GetAge(dob);
            if (age <= 10 && age > 65) {
                alert("The minimum age requirement between 16 to 65 years.");
            }
            document.getElementById('age').value = age;
            $("#plans").empty();

            var childAge = document.getElementById("child-age-area");
            childAge.className = "";
            childAge.innerHTML = "";

            data =  {"age": $('#age').val() };
            $.ajax({
                url: 'http://103.254.85.142/calc_api/plan.php',
                type: 'POST',
                data : data,
                dataType: "json",
                crossDomain:true,
                success: function (data, textStatus, xhr) {
                    //alert(data.plan[0].PLAN);
                    for (i=0; i < data.plan.length; i++){
                        $("#plans").append('<option value=' + data.plan[i].CODE + '>' + data.plan[i].CODE + ' - ' + data.plan[i].PLAN + '</option>');
                    }
                },
                error: function (xhr, textStatus, errorThrown) {
                    console.log(errorThrown);
                }
            });

        });

        function GetAge(birthDate) {
            var today = new Date();
            var age = today.getFullYear() - birthDate.getFullYear();

            if (today.getMonth() < birthDate.getMonth()){
                var today_month = today.getMonth() + 12;
                var m = today_month - birthDate.getMonth();
                if(m < 6){
                    age--;
                }
            }else{
                var m = today.getMonth() - birthDate.getMonth();
                if(m > 5){
                    age++;
                }
            }
            return age;
        }
    });

    $("#plans").change(function(){
        $("#term").empty();
        $("#inwords").empty();
        document.getElementById('premium').value = "";
        var plan = ($('#plans option:selected').val());
        if (plan =='08'){
            $("#child_age").empty();
            var childAge = document.getElementById("child-age-area");
            childAge.className += "form-group";

            childAge.innerHTML =
                    '<label for="input" class="col-sm-3 control-label">Child Age:</label>\
                     <div class="col-sm-4">\
                         <div class="input-group">\
                          <span class="input-group-addon"><i class="glyphicon glyphicon-time"></i></span>\
                          <select class="form-control input-sm" id= "child_age" name= "child_age">\
                          </select>\
                         </div>\
                     </div>';

            data =  { "plan": $('#plans').val(), "age": $('#age').val() };
            $.ajax({
                url: 'http://172.17.11.90/filic_api/premium/childAge',
                type: 'POST',
                data : data ,
                dataType: 'json',
                crossDomain: true,
                success: function (data, textStatus, xhr) {
                    data = JSON.parse(data);
                    for (i=0; i < data.length; i++){
                        $("#child_age").append('<option value=' + data[i].C_AGE + '>'  + data[i].C_AGE + '</option>');
                    }
                },
                error: function (xhr, textStatus, errorThrown) {
                    console.log(errorThrown);
                }
            });
        }else{

            var childAge = document.getElementById("child-age-area");
            childAge.className = "";
            childAge.innerHTML = "";

            data =  { "plan": $('#plans').val(), "age": $('#age').val() };
            $.ajax({
                url: 'http://172.17.11.90/filic_api/premium/term',
                type: 'POST',
                data : data ,
                dataType: 'json',
                crossDomain: true,
                success: function (data, textStatus, xhr) {
                    data = JSON.parse(data);
                    for (i=0; i < data.length; i++){
                        $("#term").append('<option value=' + data[i].TERM + '>'  + data[i].TERM + '</option>');
                    }
                },
                error: function (xhr, textStatus, errorThrown) {
                    console.log(errorThrown);
                }
            });
        }
    })

    $("#view-product-details").click(function(){
        var planId = document.getElementById('plans').val();
        alert( "I am alert:" +planId);
    });

    $('#child-age-area').on('change', '#child_age', function() {
        $("#term").empty();
        $("#inwords").empty();
        document.getElementById('premium').value = "";
        data =  { "plan": $('#plans').val(), "age": $('#age').val(), "cage": $('#child_age').val() };
        $.ajax({
            url: 'http://172.17.11.90/filic_api/premium/term',
            type: 'POST',
            data : data ,
            dataType: 'json',
            crossDomain: true,
            success: function (data, textStatus, xhr) {
                data = JSON.parse(data);
                for (i=0; i < data.length; i++){
                    $("#term").append('<option value=' + data[i].TERM + '>'  + data[i].TERM + '</option>');
                }
            },
            error: function (xhr, textStatus, errorThrown) {
                console.log(errorThrown);
            }
        });
    })

    $("#term").change(function(){
        $("#inwords").empty();
        document.getElementById('premium').value = "";
    })

    $("#assured").change(function(){
        $("#inwords").empty();
        document.getElementById('premium').value = "";
    })

    $("#prmcalculator").submit(function(event) {
        event.preventDefault();
        var $form = $( this ),
                url = $form.attr( 'action' );
        data =  { "plan": $('#plans').val(), "age": $('#age').val(), "term": $('#term').val(), "mode": $('#mode').val(), "assure": $('#assured').val() };
        $.ajax({
            url:  'http://172.17.11.90/filic_api/premium/getPremium',
            type: 'POST',
            dataType: 'json',
            data: data,
            success: function (data, textStatus, xhr) {
                var rate = data.plan[0].RATE;

                $x = data.MODE;
                if ($x == 1){var prm = (rate * data.assure)/1000;}
                else if($x == 2){var prm = ((rate * data.assure)/1000) * 0.525;}
                var prm = (rate * data.assure)/1000;
                //prm = Math.round(prm);
                prm = parseFloat(prm).toFixed(2);

                //document.getElementById('premium').value = parseFloat(prm).toFixed(2);
                document.getElementById('premium').value = prm;

                $x = data.mode;
                if ($x == 1){$mode = ' per year.';}
                else if($x == 2){$mode = ' per 6 month.';}
                else if($x == 3){$mode = ' per 3 month.';}
                else if($x == 4){$mode = ' per month.';}
                else if($x == 5){$mode = ' in one time.';}

                document.getElementById("inwords").innerHTML = "You have choose TK." + data.assure +" assured amount for " +data.plan[0].TERM+ " years with premium TK"+prm+ " yearly."  ;
            },
            error: function (xhr, textStatus, errorThrown) {
                console.log(errorThrown);
            }
        });
    })


    $(function() {
        $('#holder-dob').datetimepicker({
            startDate: '-3d',
            widgetParent: 'body',
            pickTime: false
        });
    });

</script>