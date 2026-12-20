base_path = "/filic_phalcon/";
if(window.location.host.localeCompare('fareastislamilife.com') == 0 ){
    base_path = "";
}
$(document).ready(function(){
    $("#myCarousel").carousel();
    $('.dropdown-toggle').dropdown();
    $('.nav-collapse').toggle();

    //Tabs Box
    if($('.tabs-box').length){

        //Tabs
        $('.tabs-box .tab-buttons .tab-btn').on('click', function(e) {

            e.preventDefault();
            var target = $($(this).attr('href'));

            target.parents('.tabs-box').children('.tab-buttons').children('.tab-btn').removeClass('active-btn');
            $(this).addClass('active-btn');
            target.parents('.tabs-box').children('.tab-content').children('.tab').fadeOut(0);
            target.parents('.tabs-box').children('.tab-content').children('.tab').removeClass('active-tab');
            $(target).fadeIn(300);
            $(target).addClass('active-tab');
        });

    }
    /*block hover*/

    $("#business-info").hover(function() {
        $("#business-info").addClass("catGroup-hover-bg");
        $("#btn-buss-info").addClass("btn-style-bg");
    }, function() {
        $("#business-info").removeClass("catGroup-hover-bg");
        $("#btn-buss-info").removeClass("btn-style-bg");
    });

    $("#claim").hover(function() {
        $("#claim").addClass("catGroup-hover-bg");
        $("#btn-claim").addClass("btn-style-bg");
    }, function() {
        $("#claim").removeClass("catGroup-hover-bg");
        $("#btn-claim").removeClass("btn-style-bg");
    });

    $("#insurance").hover(function() {
        $("#insurance").addClass("catGroup-hover-bg");
        $("#btn-insurance").addClass("btn-style-bg");
    }, function() {
        $("#insurance").removeClass("catGroup-hover-bg");
        $("#btn-insurance").removeClass("btn-style-bg");
    });

    $("#finance").hover(function() {
        $("#finance").addClass("catGroup-hover-bg");
        $("#btn-finance").addClass("btn-style-bg");
    }, function() {
        $("#finance").removeClass("catGroup-hover-bg");
        $("#btn-finance").removeClass("btn-style-bg");
    });

    $("#service").hover(function() {
        $("#service").addClass("catGroup-hover-bg");
        $("#btn-service").addClass("btn-style-bg");
    }, function() {
        $("#service").removeClass("catGroup-hover-bg");
        $("#btn-service").removeClass("btn-style-bg");
    });

    $("#office").hover(function() {
        $("#office").addClass("catGroup-hover-bg");
        $("#btn-office").addClass("btn-style-bg");
    }, function() {
        $("#office").removeClass("catGroup-hover-bg");
        $("#btn-office").removeClass("btn-style-bg");
    });

    $("#training").hover(function() {
        $("#training").addClass("catGroup-hover-bg");
        $("#btn-training").addClass("btn-style-bg");
    }, function() {
        $("#training").removeClass("catGroup-hover-bg");
        $("#btn-training").removeClass("btn-style-bg");
    });

    $("#others").hover(function() {
        $("#others").addClass("catGroup-hover-bg");
        $("#btn-others").addClass("btn-style-bg");
    }, function() {
        $("#others").removeClass("catGroup-hover-bg");
        $("#btn-others").removeClass("btn-style-bg");
    });

    /*Products*/
    $("#children").hover(function() {
        $(this).addClass("popular-product-hover-bg");
    }, function() {
        $(this).removeClass("popular-product-hover-bg");
    });

    $("#hajj").hover(function() {
        $(this).addClass("popular-product-hover-bg");
    }, function() {
        $(this).removeClass("popular-product-hover-bg");
    });

    $("#pension").hover(function() {
        $(this).addClass("popular-product-hover-bg");
    }, function() {
        $(this).removeClass("popular-product-hover-bg");
    });

    $("#deposite").hover(function() {
        $(this).addClass("popular-product-hover-bg");
    }, function() {
        $(this).removeClass("popular-product-hover-bg");
    });

});

/*Main navigation*/
$(function() {
    var cnt = 0;
    $( ".nav-toggle" ).click(function() {
        cnt++;
        if(cnt % 2 == 1)
        {
            $( ".mzr-responsive" ).slideDown( "slow", function() {
                // Animation complete.
            });
        }
        else{
            $( ".mzr-responsive" ).slideUp( "slow", function() {
                // Animation complete.
            });
        }
    });

    var cnt_inner = 0;
    $(".mzr-drop a").click(function() {
        cnt_inner++;

        if(cnt_inner % 2 == 1)
        {
            if( $(this).next().length )
            {
                $(this).next().slideDown( "slow", function() {
                    // Animation complete.
                });
            }
        }
        else{
            if( $(this).next().length )
            {
                $(this).next().slideUp( "slow", function() {
                    // Animation complete.
                });
            }
        }

        //console.log($(this));
    });

});
//home page founder & director
$(document).ready(function() {
    $(".btn-pref .btn").click(function () {
        $(".btn-pref .btn").removeClass("btn-filic").addClass("btn-default");
        $(this).removeClass("btn-default").addClass("btn-filic");
    });
});

//Directors profile modal
function profile(id)
{
    var id= $(id).attr('id');
    //cosole.log(id);
    var url = base_path+"weAre/getprofile?id="+id;
    $.post(url, function(data) {
        $("#modalContent").html("");
    })
        .success(function(data) {
        })
        .error(function(data) {
        })
        .complete(function(data) {
            $('#modalDirector').show();
            $("#modalContent").html(data.responseText);
        });
}

// Product details modal
function product_detail(id)
{
    var id= $(id).attr('id');
    //cosole.log(id);
    var url = base_path+"productPlan/getdetail?id="+id;
    $.post(url, function(data) {
        $("#modalContent").html("");
    })
        .success(function(data) {
        })
        .error(function(data) {
        })
        .complete(function(data) {
            $('#productDetail').show();
            $("#modalContent").html(data.responseText);
        });
}


function product_detailbn(id)
{
    var id= $(id).attr('id');
    //cosole.log(id);
    var url = base_path+"productPlan/getdetailbn?id="+id;
    $.post(url, function(data) {
        $("#modalContent").html("");
    })
        .success(function(data) {
        })
        .error(function(data) {
        })
        .complete(function(data) {
            $('#productDetail').show();
            $("#modalContent").html(data.responseText);
        });
}


/****For test not complete ***/
function office(id)
{
    var id= $(id).attr('id');
    var url = base_path+"OfficeInformation/getoffice?id="+id;

    data
        .success(function(data) {
        })
        .error(function(data) {
        })
        .complete(function(data) {
            $('#modalDirector').show();
            $("#modalContent").html(data.responseText);
        });
}


/*** Premium calculation ***/
$("#plans-").change(function(){
    var age = ($('#plans option:selected').val());
    $.ajax({
        url: base_path + "digitalServices/getAge?ld="+age,
        type: 'POST',
        dataType: 'json',
        data: age,
        success: function (data, textStatus, xhr) {
            //alert(typeof(data));
            //alert(data.term.length);
            document.getElementById('age').value = data.plan.min_age;
            document.getElementById('age').min = data.plan.min_age;
            document.getElementById('age').max = data.plan.max_age;
            document.getElementById('assured').value = data.plan.min_assure;

            var select = document.getElementById('term');
            document.getElementById('term').innerHTML = "";
            for (i=0; i < data.term.length; i++){
                var opt = document.createElement('option');
                opt.value = data.term[i];
                opt.innerHTML = data.term[i] +' Year' ;
                select.appendChild(opt);
            }

            var select = document.getElementById('mode');
            document.getElementById('mode').innerHTML = "";
            for (i=0; i < data.mode.length; i++){
                var opt = document.createElement('option');
                opt.value = data.mode[i];
                $x = data.mode[i];
                if ($x == 1){$mode = 'Yearly';}
                else if($x == 2){$mode = 'Half Yearly';}
                else if($x == 3){$mode = 'Quarterly';}
                else if($x == 4){$mode = 'Monthly';}
                else if($x == 5){$mode = 'Single';}
                opt.innerHTML = $mode ;
                select.appendChild(opt);
            }
        },
        error: function (xhr, textStatus, errorThrown) {
            console.log(errorThrown);
        }
    });
})

$("#age--").change(function(){
    data =  { "plan": $('#plans').val(), "age": $('#age').val() };
    $.ajax({
        url: base_path + "digitalServices/getPolicyterm",
        type: 'POST',
        dataType: 'json',
        data: data,
        success: function (data, textStatus, xhr) {
        },
        error: function (xhr, textStatus, errorThrown) {
        console.log(errorThrown);
    }
});
})

$("#age--").bind("keyup keydown", function() {
    var age = parseFloat($(this).val());
    var max = parseInt($(this).attr('max'));
    var min = parseInt($(this).attr('min'));
    if (age) {
        if (age < min || age > max) {
            $("span.agealert").html("Your age must be between " +min+ " and " +max);
        } else {
            $("span.agealert").html("");
        }
    } else {
        $("span.paymentalert").html("Your payment must be a number");
    }
});

$("#prmcalculator-").submit(function(event) {
    event.preventDefault();
    var $form = $( this ),
        url = $form.attr( 'action' );
    data =  { "plan": $('#plans').val(), "age": $('#age').val(), "term": $('#term').val(), "mode": $('#mode').val(), "assure": $('#assured').val() };
    $.ajax({
        url: base_path+ "digitalServices/getPremium",
        type: 'POST',
        dataType: 'json',
        data: data,
        success: function (data, textStatus, xhr) {
            var rate = data.plan[0].rate;

            $x = data.mode;
            if ($x == 1){var prm = (rate * data.assure)/1000;}
            else if($x == 2){var prm = ((rate * data.assure)/1000) * 0.525;}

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

            document.getElementById("inwords").innerHTML = "You have choose TK." + data.assure +" assured amount for " +data.plan[0].term+ " years with premium TK"+prm +$mode  ;
        },
        error: function (xhr, textStatus, errorThrown) {
            console.log(errorThrown);
        }
    });
})

//office incharge information modal
function officeIncharge(id)
{
    var id= $(id).attr('id');
    //cosole.log(id);
    var url = base_path+"OfficeInformation/getOfficeInchargeInfo?id="+id;
    $.post(url, function(data) {
        $("#modalContent").html("");
    })
        .success(function(data) {
        })
        .error(function(data) {
        })
        .complete(function(data) {
            $('#modalIncharge').show();
            $("#modalContent").html(data.responseText);
        });
}

//office map information modal
function officemap(id)
{
    var id= $(id).attr('id');
    //cosole.log(id);
    var url = base_path+"OfficeInformation/getOfficeMapInfo?id="+id;
    $.post(url, function(data) {
        $("#modalContent").html("");
    })
        .success(function(data) {
        })
        .error(function(data) {
        })
        .complete(function(data) {
            $('#modalIncharge').show();
            $("#modalContent").html(data.responseText);
        });
}

function print_report()
{
    $('.statement-details').printThis();
    $('.statement-details').printThis({
        footer: "<h5>Note: This is software generated statement.</h5>"
    });
}

function print_hospitalList()
{
    $('.print-area').printThis();
    $('.print-area').printThis({
        footer: "<h5>Fareast Islami Life Insurance Company Limited</h5>"
    });
}


$("#print_statement").click(function(){
    var content = $(".statement-details").html();
    //data =  { "content": content};
    data = { content: content };
    $.ajax({
        url         : base_path+ "digitalServices/print_statement",
        type        : "POST",
        data        : data,
        success : function(data){
            console.log('reply is' + data.reply);
            alert(data.reply);
        },
        error : function(XMLHttpRequest, textStatus, errorThrown) {
            alert('There was an error.');
        }
    });
});
