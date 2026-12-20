{{ stylesheet_link('css/bootstrap-timepicker.min.css') }}
{{ javascript_include('js/ckeditor/ckeditor.js') }}
{{ javascript_include('js/bootstrap-timepicker.min.js') }}
<form method="post" autocomplete="off" enctype= "multipart/form-data" class='form-post' accept-charset="UTF-8" role="form" action="">

    <ul class="pager">
        <li class="previous pull-left">
            {{ link_to("priceSensitives", "&larr; Go Back") }}
        </li>
        <li class="pull-right">
            {{ submit_button("Save", "class": "btn btn-success") }}
        </li>
    </ul>
    {{ content() }}

    <div class="center scaffold">

        <h2> Edit File</h2>
        {{ form.render("id") }}


        <div class="clearfix">
            <label for="title">Title</label>
            {{ form.render("title") }}
        </div>

        <div class="clearfix">
            <label for="isActive">Is Active? </label>
            {{ form.render("isActive") }}
        </div>

        <div class="clearfix">
            <label for="post_date">Post Date: </label>
            {{ form.render("post_date") }}
        </div>

        <div class="clearfix">
            <label for="files[]">Photo: </label>
            <input type="file" name="files[]" multiple>
        </div>
    </div>
</form>