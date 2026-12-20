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
                        <label for="table_en">Table Name English</label>
                        {{ form.render("table_en") }}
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
                        <label for="table_bn">Table Name Bangla</label>
                        {{ form.render("table_bn") }}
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
        <div class="container">
            <div class="row clearfix">
                <div class="col-md-12 column">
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
                                Criteria Description En
                            </th>
                            <th class="text-center">
                                Criteria Name Bangla
                            </th>
                            <th class="text-center">
                                Criteria Description Bn
                            </th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr id='cria0'>
                            <td>
                                1
                            </td>
                            <td>
                                {#<input type="text" id='ecname[0]' name='ecname[0]'  placeholder='Name En' class="form-control"/>#}
                                {{ form.render("ecname[]") }}
                            </td>
                            <td>
                                {#<textarea rows="3" id='ecdes[0]' name='ecdes[0]' placeholder='Description En' class="form-control"></textarea>#}
                                {{ form.render("ecdes[]") }}
                            </td>
                            <td>
                                {#<input type="text" id='bcname[0]' name='bcname[0]' placeholder='Name Bn' class="form-control"/>#}
                                {{ form.render("bcname[]") }}
                            </td>
                            <td>
                                {#<textarea rows="3" id="'bcdes[0]" name='bcdes[0]' placeholder='Description Bn' class="form-control"></textarea>#}
                                {{ form.render("bcdes[]") }}
                            </td>
                        </tr>
                        <tr id='cria1'></tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <a id="add_criteria_row" class="btn btn-default pull-left">Add Row</a><a id='delete_criteria_row' class="pull-right btn btn-danger">Delete Row</a>
        </div>
    </div>
</form>
<script type="text/javascript">
    $(document).ready(function(){
        var i=1;
        $("#add_criteria_row").click(function(){
            $('#cria'+i).html("<td>"+ (i+1) +"</td><td>"+'{{ form.render("ecname[]") }}'+" </td><td>"+'{{ form.render("ecdes[]") }}'+"</td><td>"+'{{ form.render("bcname[]") }}'+"</td><td>"+'{{ form.render("bcdes[]") }}'+"</td>");
            $('#tab_criteria').append('<tr id="cria'+(i+1)+'"></tr>');
            i++;
        });
        $("#delete_criteria_row").click(function(){
            if(i>1){
                $("#cria"+(i-1)).html('');
                i--;
            }
        });
    });

    $("#new_product").submit(function(){
        var rowCriteria = $('#tab_criteria >tbody >tr').length - 1;
        var rowBenefit = $('#tab_benefit >tbody >tr').length - 1;
        //alert("Benefit" + rowBenefit);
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


<script>
    $('#cria_copy'+i).html("<td>"+ (i+1) +"</td><td><input name='ecname["+i+"]' type='text' placeholder='Criteria Name En' class='form-control input-md'  /> </td><td><textarea rows='3' id='ecdes["+i+"]'  name='ecdes["+i+"]' type='text' placeholder='Criteria Description En'  class='form-control input-md'></textarea></td><td><input  name='bcname["+i+"]' type='text' placeholder='Criteria Name Bn'  class='form-control input-md'></td><td><textarea rows='3' id='bcdes["+i+"]'  name='bcdes["+i+"]' type='text' placeholder='Criteria Description En'  class='form-control input-md'></textarea></td>");
</script>

