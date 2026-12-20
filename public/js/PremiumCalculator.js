<script type="text/javascript">
$(document).ready(function(){
    data = {};
$.ajax({ url: "http://172.17.11.90/filic_api/premium",
    context: document.body,
    type : 'get',
    data : data ,
    crossDomain: true,
    success: function (data, textStatus, xhr) {
    console.log(data);
    //alert(typeof(data));
    //alert(data[0].PLAN);
    //alert(data.length);
    for (i=0; i < data.length; i++){
    $("#plans").append('<option value=' + data[i].CODE + '>' + data[i].CODE + ' - ' + data[i].PLAN + '</option>');
    }
},
error: function (xhr, textStatus, errorThrown) {
    console.log(errorThrown);
    }
});
});

$("#plans").change(function(){
    $("#age").empty();
    $("#term").empty();
    $("#inwords").empty();
    document.getElementById('premium').value = "";
    var plan = ($('#plans option:selected').val());
    if (plan =='08')
    {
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

    data =  { "plan": $('#plans').val() };
$.ajax({
    url: 'http://172.17.11.90/filic_api/premium/age',
    type: 'POST',
    data : data ,
    dataType: 'json',
    crossDomain: true,
    success: function (data, textStatus, xhr) {
    data = JSON.parse(data);
    for (i=0; i < data.length; i++){
    $("#age").append('<option value=' + data[i].AGE + '>'  + data[i].AGE + '</option>');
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

    data =  { "plan": $('#plans').val() };
$.ajax({
    url: 'http://172.17.11.90/filic_api/premium/age',
    type: 'POST',
    data : data ,
    dataType: 'json',
    crossDomain: true,
    success: function (data, textStatus, xhr) {
    data = JSON.parse(data);
    for (i=0; i < data.length; i++){
    $("#age").append('<option value=' + data[i].AGE + '>'  + data[i].AGE + '</option>');
    }
},
error: function (xhr, textStatus, errorThrown) {
    console.log(errorThrown);
    }
});
};
})

$("#age").change(function(){
    var plan = ($('#plans option:selected').val());
    $("#term").empty();
    $("#inwords").empty();
    document.getElementById('premium').value = "";
    if (plan =='08'){
    $("#child_age").empty();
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

$(document).ready(function(){
    $("#cal-age").click(function(){
        var date = $("#holder-dob").find("input").val();
        alert(date);
    });
});


</script>