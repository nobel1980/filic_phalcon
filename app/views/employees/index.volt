{{ content() }}

<ul class="pager">
    <li class="previous pull-left">
        {{ link_to("employees/index", "&larr; Go Back") }}
    </li>
    <li>
        {{ link_to("employees/find", "Search", "class": "btn btn-primary") }}
    </li>
    <li class="pull-right">
        {{ link_to("employees/create", "Create Incharge", "class": "btn btn-primary") }}
    </li>
</ul>

{% for employee in page.items %}
{% if loop.first %}
<table class="table table-bordered table-striped" align="center">
    <thead>
        <tr>
            <th>Id</th>
            <th>Name</th>
            <th>Photo</th>
            <th>Office name</th>
            <th>Office type</th>
            <th>Designation</th>
            <th>Mobile</th>
        </tr>
    </thead>
{% endif %}
    <tbody>
        <tr>
            <td>{{ employee.id }}</td>
            <td>{{ employee.name }}</td>
            {% if employee.original_name is empty %}
                <td>{{ image("files/Directors/user.jpg") }}</td>
            {% else %}
                <td>{{ image("files/OfficeIncharges/" ~ employee.file_name ~ "." ~ employee.extension) }}</td>
            {% endif %}
            <td>{{ employee.office.name }}</td>
            <td>{{ employee.office_type == 'E' ? 'Ekok' : 'Sarbojonin' }}</td>
            <td>{{ employee.designation.name }} (Dev-{{ employee.designation_code }}) </td>
            <td>{{ employee.mobile }}</td>


            <td width="12%">{{ link_to("employees/edit/" ~ employee.id, '<i class="icon-pencil"></i> Edit', "class": "btn") }}</td>
            <td width="12%">{{ link_to("employees/delete/" ~ employee.id, '<i class="icon-remove"></i> Delete', "class": "btn") }}</td>
        </tr>
    </tbody>
{% if loop.last %}
    <tbody>
        <tr>
            <td colspan="20" align="right">
                <div class="btn-group">
                    {{ link_to("employees/index", '<i class="icon-fast-backward"></i> First', "class": "btn") }}
                    {{ link_to("employees/index?page=" ~ page.before, '<i class="icon-step-backward"></i> Previous', "class": "btn ") }}
                    {{ link_to("employees/index?page=" ~ page.next, '<i class="icon-step-forward"></i> Next', "class": "btn") }}
                    {{ link_to("employees/index?page=" ~ page.last, '<i class="icon-fast-forward"></i> Last', "class": "btn") }}
                    <span class="help-inline">{{ page.current }}/{{ page.total_pages }}</span>
                </div>
            </td>
        </tr>
    <tbody>
</table>
{% endif %}
{% else %}
    No incharges are recorded
{% endfor %}


