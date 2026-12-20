<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datetimepicker/4.17.47/css/bootstrap-datetimepicker.min.css" rel="stylesheet">
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datetimepicker/4.17.47/js/bootstrap-datetimepicker.min.js"></script>

{#{{ stylesheet_link('css/bootstrap-timepicker.min.css') }}
{{ javascript_include('js/bootstrap-timepicker.min.js') }}#}



<main class="main-content">
    <div id="calculator" style="margin-top:50px;" class="mainbox col-md-6 col-md-offset-3 col-sm-8 col-sm-offset-2">
        <div class="panel panel-info" >
            <div class="panel-heading">
                <div class="panel-title">Test Datepicker</div>
            </div>
            <div style="padding-top:30px" class="panel-body" >
                <form method="POST" role="form" action = "" autocomplete="off" id="prmcalculator" class="form-horizontal" name="prmcalculatorform">
                    <div class="form-group">
                        <label for="input" class="col-sm-3 control-label">Date of Birth:</label>
                        <div class="col-sm-6">
                            <div class="input-group date">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-user"></i></span>
                                <input data-date-format="MM/DD/YYYY" type="text" class="form-control" id="holder-dob" name="holder-dob">
                                <span class="input-group-addon">
                                    <span class="glyphicon glyphicon-calendar"></span>
                                </span>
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
                                <input type="text" class="form-control" id="premium" disabled  name="total_premium">
                                <span class="input-group-addon">Year's</span>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</main>



<script type="text/javascript">

    $(document).ready(function(){
        $('#holder-dob').datetimepicker({
            //pickTime: false
            format: 'mm/dd/yyyy'

        });


        $("#cal-age").click(function(){

            var dob = new Date(document.getElementById('holder-dob').value);
            //year = date.getFullYear();
            var age = GetAge(dob);
            alert(age);
            document.getElementById('premium').value = age;

        });

/*        $('#holder-dob').datepicker("option", "onSelect", function(dateText, inst) {
            var dob = $(this).datepicker('getDate');
            var age = GetAge(dob);
            if (age >= 16 && age < 18) {
                alert("The minimum age requirement for supplementary card applicant is 18 years old. For applicant aged 16 and 17, and are going overseas to study, please submit the letter of acceptance from the education institution.");
            }
        });*/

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

</script>