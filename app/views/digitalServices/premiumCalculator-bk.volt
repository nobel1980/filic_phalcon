<main class="main-content">
    <div class="container">
        <div class="price-box">
            <div class="row">
                <div class="col-sm-6">
                    <form class="form-horizontal form-pricing" role="form">
                        <div class="price-slider">
                            <h4 class="great">Plan</h4>
                            <span>Select one</span>
                            <div class="col-sm-12">
                                <a class="btn btn-success btn-select btn-select-light">
                                    <input type="hidden" class="btn-select-input" id="" name="" value="" />
                                    <span class="btn-select-value">Select an Item</span>
                                    <span class='btn-select-arrow glyphicon glyphicon-chevron-down'></span>
                                    <?php echo $this->tag->select(array(
                                    "plans",
                                    $plans,
                                    "using" => array("id", "title"),
                                    'useEmpty' => true,
                                    'emptyText' => 'Select one',
                                    'emptyValue' => '',
                                    "required" => "true"
                                    )) ?>

                                </a>
                            </div>
                        </div>
                        <div class="price-slider">
                            <h4 class="great">Age</h4>
                            <span>Minimum 20 years required</span>
                            <div class="col-sm-12">
                                <div id="slider_amirol"></div>
                            </div>
                        </div>
                        <div class="price-slider">
                            <h4 class="great">Policy Term</h4>
                            <span>Please choose one</span>
                            <div class="btn-group btn-group-justified">
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block month active-month selected-month" id='24month'>10 Years</button>
                                </div>
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block month" id='18month'>15 Years</button>
                                </div>
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block month" id='12month'>20 Years</button>
                                </div>
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block month" id='12month'>25 Years</button>
                                </div>
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block month" id='12month'>30 Years</button>
                                </div>
                            </div>
                        </div>
                        <div class="price-slider">
                            <h4 class="great">Mode of Payment</h4>
                            <span>Please choose one</span>
                            <input name="sliderVal" type="hidden" id="sliderVal" value='0' readonly="readonly" />
                            <input name="month" type="hidden" id="month" value='24month' readonly="readonly" />
                            <input name="term" type="hidden" id="term" value='quarterly' readonly="readonly" />
                            <div class="btn-group btn-group-justified">
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block term active-term selected-term" id='quarterly'>Yearly</button>
                                </div>
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block term" id='monthly'>Half Yearly</button>
                                </div>
                                <div class="btn-group btn-group-lg">
                                    <button type="button" class="btn btn-success btn-lg btn-block term" id='weekly'>Quarterly</button>
                                </div>
                            </div>
                        </div>

                </div>
                <div class="col-sm-6">
                    <div class="price-form">

                        <div class="form-group">
                            <div class="row">
                                <div class="col-sm-6">
                                    <label for="amount_amirol" class="control-label">Premium (Tk): </label>
                                    <span class="help-text">Amount that you need to pay</span>
                                </div>
                                <div class="col-sm-6">
                                    <input type="hidden" id="amount_amirol" class="form-control">
                                    <!-- <p class="price lead" id="total"></p> -->
                                    <input class="price lead" name="totalprice" type="text" id="total" disabled="disabled" style="" />
                                </div>
                            </div>
                        </div>
                        <div style="margin-top:30px"></div>
                        <hr class="style">

                        <div class="form-group">
                            <div class="col-sm-12">
                                <button type="submit" class="btn btn-success btn-lg btn-block">Proceed <span class="glyphicon glyphicon-chevron-right"></span></button>
                            </div>
                        </div>

                    </div>

                    </form>
                </div>

            </div>

        </div>

    </div>
</main>
<script src="https://code.jquery.com/ui/1.10.4/jquery-ui.min.js"></script>
<style>
.btn-select {
    position: relative;
    padding: 0;
    min-width: 236px;
    width: 100%;
    border-radius: 0;
    margin-bottom: 20px;
}

.btn-select .btn-select-value {
    padding: 6px 12px;
    display: block;
    position: absolute;
    left: 0;
    right: 34px;
    text-align: left;
    text-overflow: ellipsis;
    overflow: hidden;
    border-top: none !important;
    border-bottom: none !important;
    border-left: none !important;
}

.btn-select .btn-select-arrow {
    float: right;
    line-height: 20px;
    padding: 6px 10px;
    top: 0;
}

.btn-select ul {
    display: none;
    background-color: white;
    color: black;
    clear: both;
    list-style: none;
    padding: 0;
    margin: 0;
    border-top: none !important;
    position: absolute;
    left: -1px;
    right: -1px;
    top: 33px;
    z-index: 999;
}

.btn-select ul li {
    padding: 3px 6px;
    text-align: left;
}

.btn-select ul li:hover {
    background-color: #f4f4f4;
}

.btn-select ul li.selected {
    color: white;
}

.btn-select.btn-success:hover, .btn-select.btn-success:active, .btn-select.btn-success.active {
    border-color: #4cae4c;
}

.btn-select.btn-success ul li.selected {
    background-color: #4cae4c;
    color: white;
}

.btn-select.btn-success ul {
    border: #4cae4c 1px solid;
}

.btn-select.btn-success .btn-select-value {
    background-color: #5cb85c;
    border: #4cae4c 1px solid;
}

.btn-select.btn-success:hover, .btn-select.btn-success.active {
    background-color: #449d44;
}

.btn-select.btn-select-light .btn-select-value {
    background-color: white;
    color: black;
}
/******/
    .price-box {
        margin: 0 auto;
        background: #E9E9E9;
        border-radius: 10px;
        padding: 40px 15px;
        /*width: 500px;*/
    }

    .ui-widget-content {
        border: 5px solid #bdc3c7;
        background: #e1e1e1;
        color: #222222;
        margin-top: 1px;
    }

    .ui-slider .ui-slider-handle {
        position: absolute;
        z-index: 2;
        width: 7.6em;
        height: 2.7em;
        cursor: default;
        margin: 0 -40px auto !important;
        text-align: center;
        line-height: 30px;
        color: #FFFFFF;
        font-size: 12px;
    }

    .ui-slider .ui-slider-handle .glyphicon {
        color: #FFFFFF;
        margin: 0 1px;
        font-size: 11px;
        opacity: 0.7;
    }

    .ui-corner-all {
        border-radius: 20px;
    }

    .ui-slider-horizontal .ui-slider-handle {
        top: -.9em;
    }

    .ui-state-default,
    .ui-widget-content .ui-state-default {
        border: 1px solid #f9f9f9;
        background: #5cb85c;
    }

    .ui-slider-horizontal .ui-slider-handle {
        margin-left: -0.5em;
    }

    .ui-slider .ui-slider-handle {
        cursor: pointer;
    }

    .ui-slider a,
    .ui-slider a:focus {
        cursor: pointer;
        outline: none;
    }

    .price, .lead p {
        font-weight: 600;
        font-size: 32px;
        display: inline-block;
        line-height: 60px;
        border:0;
        width: 245px;
    }

    h4.great {
        background: #00ac98;
        margin: 0 0 25px -60px;
        padding: 7px 15px;
        color: #ffffff;
        font-size: 18px;
        font-weight: 600;
        border-radius: 5px;
        display: inline-block;
        -moz-box-shadow:    2px 4px 5px 0 #ccc;
        -webkit-box-shadow: 2px 4px 5px 0 #ccc;
        box-shadow:         2px 4px 5px 0 #ccc;
    }

    .total {
        border-bottom: 1px solid #7f8c8d;
        /*display: inline;
        padding: 10px 5px;*/
        position: relative;
        padding-bottom: 20px;
    }

    .total:before {
        content: "";
        display: inline;
        position: absolute;
        left: 0;
        bottom: 5px;
        width: 100%;
        height: 3px;
        background: #7f8c8d;
        opacity: 0.5;
    }

    .price-slider {
        margin-bottom: 70px;
    }

    .price-slider span {
        font-weight: 200;
        display: inline-block;
        color: #7f8c8d;
        font-size: 13px;
    }

    .form-pricing {
        background: #ffffff;
        padding: 20px;
        border-radius: 4px;
    }

    .price-form {
        background: #ffffff;
        margin-bottom: 10px;
        padding: 20px;
        border: 1px solid #eeeeee;
        min-height: 520px;
        border-radius: 4px;
        /*-moz-box-shadow:    0 5px 5px 0 #ccc;
          -webkit-box-shadow: 0 5px 5px 0 #ccc;
          box-shadow:         0 5px 5px 0 #ccc;*/
    }

    .form-group {
        margin-bottom: 0;
    }

    .form-group span.price {
        font-weight: 200;
        display: inline-block;
        color: #7f8c8d;
        font-size: 14px;
    }

    .help-text {
        display: block;
        margin-top: -10px;
        margin-bottom: 10px;
        color: #737373;
        /*position: absolute;*/
        /*margin-left: 20px;*/
        font-weight: 200;
        /*text-align: right;*/
        width: 188px;
    }

    .price-form label {
        font-weight: 200;
        font-size: 21px;
    }

    .ui-slider-range-min {
        background: #2980b9;
    }
</style>

<script>
    var p = {

        0: "20 Years",
        1: "21 Years",
        2: "22 Years",
        3: "23 Years",
        4: "24 Years",
        5: "25 Years",
        6: "26 Years",
        7: "27 Years",
        8: "28 Years",
        9: "29 Years",
        10: "30 Years",
        11: "31 Years",
        12: "32 Years",
        13: "33 Years",
        14: "34 Years",
        15: "35 Years",
        16: "36 Years",
        17: "37 Years",
        18: "38 Years",
        19: "39 Years",
        20: "40 Years",
        21: "41 Years",
        22: "42 Years",
        23: "43 Years",
        24: "44 Years",
        25: "45 Years",
        26: "46 Years",
        27: "47 Years",
        28: "48 Years"
    };

    $(document).ready(function() {
        $("#slider_amirol").slider({
            range: "min",
            animate: true,

            min: 0,
            max: 28,
            step: 1,
            slide:
                    function(event, ui)
                    {
                        update(1,ui.value); //changed

                    }
        });

        $(".btn-select").each(function (e) {
            var value = $(this).find("ul li.selected").html();
            if (value != undefined) {
                $(this).find(".btn-select-input").val(value);
                $(this).find(".btn-select-value").html(value);
            }
        });
    });
    function update(slider,val) {

        if(undefined === val) val = 0;
        var amount = p[val];

        $('#sliderVal').val(val);

        $('#slider_amirol a').html('<label><span class="glyphicon glyphicon-chevron-left"></span> '+amount+' <span class="glyphicon glyphicon-chevron-right"></span></label>');
    }

    $('.dropdown-inverse li > a').click(function(e) {
        $('.status').text(this.innerHTML);
    });

    $(document).on('click', '.btn-select', function (e) {
        e.preventDefault();
        var ul = $(this).find("ul");
        if ($(this).hasClass("active")) {
            if (ul.find("li").is(e.target)) {
                var target = $(e.target);
                target.addClass("selected").siblings().removeClass("selected");
                var value = target.html();
                $(this).find(".btn-select-input").val(value);
                $(this).find(".btn-select-value").html(value);
            }
            ul.hide();
            $(this).removeClass("active");
        }
        else {
            $('.btn-select').not(this).each(function () {
                $(this).removeClass("active").find("ul").hide();
            });
            ul.slideDown(300);
            $(this).addClass("active");
        }
    });

    $(document).on('click', function (e) {
        var target = $(e.target).closest(".btn-select");
        if (!target.length) {
            $(".btn-select").removeClass("active").find("ul").hide();
        }
    });

</script>