{{ content() }}

<ul class="pager">
    <li class="previous pull-left">
        {{ link_to("employees/index", "&larr; Go Back") }}
    </li>
    <li class="pull-right">
        {{ link_to("employees/create", "Create Incharge", "class": "btn btn-primary") }}
    </li>
</ul>

<form method="post" action="{{ url("employees/searchView") }}" autocomplete="off">

    <div class="center scaffold">

        <h2>Find an Office Incharge</h2>
            <div class="clearfix">
                <label for="office_type_id">Office Type:</label>
                {{ form.render("office_type_id") }}
            </div>
            <div class="clearfix">
                <label for="parent_id">Office</label>
                {{ form.render("parent_id") }}
            </div>

            <div class="clearfix">
                {{ submit_button("Search", "class": "btn btn-primary") }}
            </div>

    </div>

</form>