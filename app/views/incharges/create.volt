<form method="post" autocomplete="off" enctype= "multipart/form-data" class='form-post' accept-charset="UTF-8" role="form" action="">

    <ul class="pager">
        <li class="previous pull-left">
            {{ link_to("incharges", "&larr; Go Back") }}
        </li>
    </ul>

    {{ content() }}

    <div class="center scaffold">
        <h2>Create a Incharge Profile</h2>
        <hr>
        <div class="well well-sm">
            <div class="row">
                <div class ="span5">
                    <div class="clearfix">
                        <label for="name">Name</label>
                        {{ form.render("name") }}
                    </div>

                    <div class="clearfix">
                        <label for="designation">Designation:  </label>
                        {{ form.render("designation") }}
                    </div>
                    <div class="clearfix">
                        <label for="files[]">Photo: </label>
                        <input type="file" name="files[]" multiple>
                    </div>
                    <span>Image size: 100 X 125</span>
                    <div class="clearfix">
                        <label for="active">Active:  </label>
                        {{ form.render("active") }}
                    </div>
                </div>
            </div>
        </div>
    </div>
    <ul class="pager">
        <li class="previous pull-left">
            {{ submit_button("Save", "class": "btn btn-success") }}
        </li>
    </ul>
</form>


