{{ javascript_include('js/ckeditor/ckeditor.js') }}

<form method="post" autocomplete="off" enctype= "multipart/form-data" id="new_product" class='form-post' accept-charset="UTF-8" role="form" action="">

    <ul class="pager">
        <li class="previous pull-left">
            {{ link_to("products", "&larr; Go Back") }}
        </li>
        <li class="pull-right">
            {{ submit_button("Save", "class": "btn btn-success") }}
        </li>
    </ul>

    {{ content() }}

    <div class="center scaffold">
        <h2>Create a product</h2>
        <div class="well well-sm">
            <div class="row">
                <div class ="span6">
                    <div class="clearfix">
                        <label for="title">Title</label>
                        {{ form.render("title") }}
                    </div>
                    <div class="clearfix">
                        <label for="description">Product introduction:  </label>
                        {{ form.render("description") }}
                    </div>
                </div>

                <div class="span5">
                    <div class="clearfix">
                        <label for="title_bn">Title in Bangla</label>
                        {{ form.render("title_bn") }}
                    </div>

                    <div class="clearfix">
                        <label for="description_bn">Product introduction in Bangla:  </label>
                        {{ form.render("description_bn") }}
                    </div>


                </div>
            </div>
            <div class="row">
                <div class="span5">
                    <div class="clearfix">
                        <label for="parent">Insurance Group </label>
                        {{ form.render("parent") }}
                    </div>
                </div>
                <div class="span5">

                </div>
            </div>
        </div>
        <div class="row">
            <h4>Product Criteria information</h4>
            <table class="table table-bordered table-hover" id="tab_criteria">
                <thead>
                <tr >
                    <th class="text-center">
                        #
                    </th>
                    <th class="text-center">
                        Criteria Name English
                    </th>
                    <th class="text-center">
                        Criteria Description English
                    </th>
                    <th class="text-center">
                        Criteria Name Bangla
                    </th>
                    <th class="text-center">
                        Criteria Description Bangla
                    </th>

                </tr>
                </thead>
                <tbody>
                <tr id='criteria0'>
                    <td>
                        1
                    </td>
                    <td>
                        <input type="text" id=cne0' name='cne0'   placeholder='Criteria name' class="form-control txt"/>
                    </td>
                    <td>
                        <textarea rows="3" id='cde0' name='cde0' placeholder='Description' class="form-control txt"></textarea>
                    </td>
                    <td>
                        <input type="text" id='cnb0' name='cnb0'  placeholder='Criteria Bangla' class="form-control txt"/>
                    </td>
                    <td>
                        <textarea rows="3" id='cdb0' name='cdb0' placeholder='Description Bangla' class="form-control txt"></textarea>
                    </td>
                    <td>
                        <button class='btn btn-danger cur-row'>-</button>
                    </td>

                </tr>
                <tr id='criteria1'></tr>

                </tbody>
            </table>
            <div class="row">
                <div class="col-md-2 col-sm-2 col-xs-12">
                    <a id="add_criteria_row" style="color:#fff;border:1px groove #faa43d;background-color:#faa43d;padding: 10px 10px;border-radius: 0px;" class="btn pull-left add_criteria_row">Add Row</a>
                </div>
            </div>
        </div>
        <div class="row">
            <h4>Product benefit information</h4>
            <table class="table table-bordered table-hover" id="tab_benefit">
                <thead>
                <tr >
                    <th class="text-center">
                        #
                    </th>
                    <th class="text-center">
                        Name English
                    </th>
                    <th class="text-center">
                        Description English
                    </th>
                    <th class="text-center">
                        Name Bangla
                    </th>
                    <th class="text-center">
                        Description Bangla
                    </th>

                </tr>
                </thead>
                <tbody>
                <tr id='benefit0'>
                    <td>
                        1
                    </td>
                    <td>
                        <input type="text" id='bne0' name='bne0'   placeholder='Benefit name' class="form-control txt"/>
                    </td>
                    <td>
                        <textarea rows="3" id='bde0' name='bde0' placeholder='Description' class="form-control txt"></textarea>
                    </td>
                    <td>
                        <input type="text" id='bnb0' name='bnb0'  placeholder='Benefit Bangla' class="form-control txt"/>
                    </td>
                    <td>
                        <textarea rows="3" id='bdb0' name='bdb0' placeholder='Description Bangla' class="form-control txt"></textarea>
                    </td>
                    <td>
                        <button class='btn btn-danger cur-row'>-</button>
                    </td>

                </tr>
                <tr id='benefit1'></tr>

                </tbody>
            </table>
            <div class="row">
                <div class="col-md-2 col-sm-2 col-xs-12">
                    <a id="add_row" style="color:#fff;border:1px groove #faa43d;background-color:#faa43d;padding: 10px 10px;border-radius: 0px;" class="btn pull-left add_row">Add Row</a>
                </div>
            </div>
        </div>
    </div>
</form>
<script type="text/javascript">
    $(document).ready(function(){
        var j=1;
        $(".add_criteria_row").click(function(){
            $('#criteria'+j).append("<td>"+ (j+1) +"</td><td><input id='cne"+j+"' name='cne"+j+"'  type='text' placeholder='Criteria Name' class='form-control input-md'  /> </td>      <td><textarea id='cnd"+j+"'  name='cnd"+j+"' row='3' placeholder='Description'  class='form-control input-md txt'></textarea></td><td><input id='cnb"+j+"'  name='cnb"+j+"' type='text' placeholder='Criteria Bangla'  class='form-control input-md txt'></td><td><textarea id='cdb"+j+"'  name='cdb"+j+"'  row='3'  placeholder='Description Bangla'  class='form-control input-md'></textarea></td> <td><button class='btn btn-danger cur-row'>-</button></td>");

            $('#tab_criteria').append('<tr id="criteria'+(j+1)+'"></tr>');

            var rno=j-1;
            j++;
        });
        $("#delete_criteria_row").click(function(){
            if(j>1){
                $("#criteria"+(j-1)).remove();
                j--;
            }
        });

        $(document).on("click","button.cur-row",function()
        {

            var rowId=$(this).parent().parent().attr("id");
            $("#"+rowId).remove();
        });

        var i=1;
        $(".add_row").click(function(){
            $('#benefit'+i).append("<td>"+ (i+1) +"</td><td><input id='bne"+i+"' name='bne"+i+"'  type='text' placeholder='Benefit Name' class='form-control input-md'  /> </td>      <td><textarea id='bnd"+i+"'  name='bnd"+i+"' row='3' placeholder='Description'  class='form-control input-md txt'></textarea></td><td><input id='bnb"+i+"'  name='bnb"+i+"' type='text' placeholder='Benefit Bangla'  class='form-control input-md txt'></td><td><textarea id='bdb"+i+"'  name='bdb"+i+"'  row='3'  placeholder='Description Bangla'  class='form-control input-md'></textarea></td> <td><button class='btn btn-danger cur-row'>-</button></td>");

            $('#tab_benefit').append('<tr id="benefit'+(i+1)+'"></tr>');

            var rno=i-1;
            i++;
        });
        $("#delete_row").click(function(){
            if(i>1){
                $("#benefit"+(i-1)).remove();
                i--;
            }
        });

        $(document).on("click","button.cur-row",function()
        {

            var rowId=$(this).parent().parent().attr("id");
            $("#"+rowId).remove();
        });
    });

    $("#new_product").submit(function(){
        var rowCriteria = $('#tab_criteria >tbody >tr').length - 1;
        var rowBenefit = $('#tab_benefit >tbody >tr').length - 1;
        alert("Benefit" + rowBenefit);
        $.ajax({
            url: base_path + "products/create",
            type: 'POST',
            dataType: 'json',
            data: rowCriteria,
            success: function (data, textStatus, xhr) {

            },
            error: function (xhr, textStatus, errorThrown) {
                console.log(errorThrown);
            }
        });
    })
</script>




