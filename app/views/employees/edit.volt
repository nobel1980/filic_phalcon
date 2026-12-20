
<form method="post" autocomplete="off" enctype= "multipart/form-data" class='form-post' accept-charset="UTF-8" role="form" action="">

    <ul class="pager">
        <li class="previous pull-left">
            {{ link_to("employees", "&larr; Go Back") }}
        </li>
    </ul>

    {{ content() }}

    <div class="center scaffold">
        <h2>Edit Office Incharge</h2>
        <hr>
        <div class="well well-sm">
            <div class="row">
                <div class ="span5">
                    <div class="clearfix">
                        <label for="name">Name</label>
                        {{ form.render("name") }}
                    </div>

                    <div class="clearfix">
                        <label for="emp_id">Employee id</label>
                        {{ form.render("emp_id") }}
                    </div>

                    <div class="clearfix">
                        <label for="designation_id">Designation</label>
                        {{ form.render("designation_id") }}
                    </div>

                    <div class="clearfix">
                        <label for="designation_code">Designation code</label>
                        {{ form.render("designation_code") }}
                    </div>
                </div>

                <div class="span5">
                    <div class="clearfix">
                        <label for="mobile">mobile No: </label>
                        {{ form.render("mobile") }}
                    </div>

                    <div class="clearfix">
                        <label for="phone">Phone No: </label>
                        {{ form.render("phone") }}
                    </div>

                    <div class="clearfix">
                        <label for="email">Email: </label>
                        {{ form.render("email") }}
                    </div>
                    <div class="clearfix">
                        <label for="files[]">Photo: </label>
                        <input type="file" name="files[]" multiple>
                    </div>
                    <span>Image size: 69 X 82</span>
                </div>
            </div>
            <div class="row">
                <div class="span5">
                    <div class="clearfix">
                        <label for="office_id">Office:  </label>
                        {{ form.render("office_id") }}
                    </div>
                </div>
                <div class="span5">
                    <div class="clearfix">
                        <label for="office_type">Office Type:  </label>
                        {{ form.render("office_type") }}
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="span5">
                    <div class="clearfix">
                        <label for="active">Active:  </label>
                        {{ form.render("active") }}
                    </div>
                </div>
                <div class="span5">
                    <div class="clearfix">
                        <label for="note">Note:  </label>
                        {{ form.render("note") }}
                    </div>
                </div>
            </div>
        </div>
    </div>
    <ul class="pager">
        <li class="pull-left">
            {{ submit_button("Save", "class": "btn btn-success") }}
        </li>
    </ul>
</form>