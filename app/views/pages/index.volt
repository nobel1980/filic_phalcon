{{ content() }}

<ul class="pager">
    <li class="previous pull-left">
        {{ link_to("pages/index", "&larr; Go Back") }}
    </li>
    <li class="pull-right">
        {{ link_to("pages/create", "Create page", "class": "btn btn-primary") }}
    </li>
</ul>

{% for contents in page.items %}
{% if loop.first %}
<table class="table table-bordered table-striped" align="center">
    <thead>
        <tr>
            <th>Id</th>
            <th>Title</th>
        </tr>
    </thead>
{% endif %}
    <tbody>
        <tr>
            <td>{{ contents.id }}</td>
            <td>{{ contents.title }}</td>

            <td width="12%">{{ link_to("pages/edit/" ~ contents.id, '<i class="icon-pencil"></i> Edit', "class": "btn") }}</td>
            <td width="12%">{{ link_to("pages/delete/" ~ contents.id, '<i class="icon-remove"></i> Delete', "class": "btn") }}</td>
        </tr>
    </tbody>
{% if loop.last %}
    <tbody>
        <tr>
            <td colspan="10" align="right">
                <div class="btn-group">
                    {{ link_to("pages/index", '<i class="icon-fast-backward"></i> First', "class": "btn") }}
                    {{ link_to("pages/index?page=" ~ page.before, '<i class="icon-step-backward"></i> Previous', "class": "btn ") }}
                    {{ link_to("pages/index?page=" ~ page.next, '<i class="icon-step-forward"></i> Next', "class": "btn") }}
                    {{ link_to("pages/index?page=" ~ page.last, '<i class="icon-fast-forward"></i> Last', "class": "btn") }}
                    <span class="help-inline">{{ page.current }}/{{ page.total_pages }}</span>
                </div>
            </td>
        </tr>
    <tbody>
</table>
{% endif %}
{% else %}
    No Pages are recorded
{% endfor %}


