{{ content() }}

<ul class="pager">
    <li class="pull-right">
        {{ link_to("trainingSchedules/create", "Create", "class": "btn btn-primary") }}
    </li>
</ul>

{% for schedules in page.items %}
{% if loop.first %}
<table class="table table-bordered table-striped" align="center">
    <thead>
        <tr>
            <th>Id</th>
            <th>Title</th>
            <th>Date</th>
            <th>isActive</th>
        </tr>
    </thead>
{% endif %}
    <tbody>
        <tr>
            <td>{{ schedules.id }}</td>
            <td>{{ schedules.title }}</td>
            <td>{{schedules.training_date }}</td>
            <td>{{ schedules.isActive == '1' ? 'Yes' : 'No' }}</td>

            <td width="12%">{{ link_to("trainingSchedules/edit/" ~ schedules.id, '<i class="icon-pencil"></i> Edit', "class": "btn") }}</td>
            <td width="12%">{{ link_to("trainingSchedules/delete/" ~ schedules.id, '<i class="icon-remove"></i> Delete', "class": "btn") }}</td>
        </tr>
    </tbody>
{% if loop.last %}
    <tbody>
        <tr>
            <td colspan="10" align="right">
                <div class="btn-group">
                    {{ link_to("trainingSchedules/index", '<i class="icon-fast-backward"></i> First', "class": "btn") }}
                    {{ link_to("trainingSchedules/index?page=" ~ page.before, '<i class="icon-step-backward"></i> Previous', "class": "btn ") }}
                    {{ link_to("trainingSchedules/index?page=" ~ page.next, '<i class="icon-step-forward"></i> Next', "class": "btn") }}
                    {{ link_to("trainingSchedules/index?page=" ~ page.last, '<i class="icon-fast-forward"></i> Last', "class": "btn") }}
                    <span class="help-inline">{{ page.current }}/{{ page.total_pages }}</span>
                </div>
            </td>
        </tr>
    <tbody>
</table>
{% endif %}
{% else %}
    No training schedules are recorded
{% endfor %}


