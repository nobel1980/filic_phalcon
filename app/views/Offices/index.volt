{{ content() }}

<ul class="pager">
    <li class="previous pull-left">
        {{ link_to("offices/index", "&larr; Go Back") }}
    </li>
    <li class="pull-right">
        {{ link_to("offices/create", "Create office", "class": "btn btn-primary") }}
    </li>
</ul>
<ul class="nav nav-tabs">
    <li class="active"><a href="#A" data-toggle="tab">Divisional Office</a></li>
    <li><a href="#B" data-toggle="tab">Service Center</a></li>
    <li><a href="#C" data-toggle="tab">Zonal Office</a></li>
</ul>
<div class="tabbable">
    <div class="tab-content">
        <div class="tab-pane active" id="A">
            <table class="table table-bordered table-striped" align="center">
                <thead>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Address</th>
                </tr>
                </thead>
                <tbody>
                {% for office in offices %}
                    <tr>
                        <td>{{ office.id }}</td>
                        <td>{{ office.name }}</td>
                        <td>{{ office.address1 }}<br>{{ office.address2 }}<br>{{ office.subdistricts.name }},{{ office.districts.name }}</td>
                        <td width="12%">{{ link_to("offices/edit/" ~ office.id, '<i class="icon-pencil"></i> Edit', "class": "btn") }}</td>
                        <td width="12%">{{ link_to("offices/delete/" ~ office.id, '<i class="icon-remove"></i> Delete', "class": "btn") }}</td>
                    </tr>
                {% else %}
                    No office are recorded
                {% endfor %}
                </tbody>
            </table>
        </div>
        <div class="tab-pane active" id="B">
            <table class="table table-bordered table-striped" align="center">
                <thead>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Parent Office</th>
                    <th>Address</th>
                </tr>
                </thead>
                <tbody>
                {% for service in services %}
                    <tr>
                        <td>{{ service.id }}</td>
                        <td>{{ service.name }}</td>
                        <td>{{ service.parent_id }}</td>
                        <td>{{ service.address1 }}<br>{{ service.address2 }}<br>{{ service.subdistricts.name }}, {{ service.districts.name }}</td>
                        <td width="12%">{{ link_to("offices/edit/" ~ service.id, '<i class="icon-pencil"></i> Edit', "class": "btn") }}</td>
                        <td width="12%">{{ link_to("offices/delete/" ~ service.id, '<i class="icon-remove"></i> Delete', "class": "btn") }}</td>
                    </tr>
                {% else %}
                    No office are recorded
                {% endfor %}
                </tbody>
            </table>
        </div>
        <div class="tab-pane active" id="C">
            <table class="table table-bordered table-striped" align="center">
                <thead>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Address ID</th>
                </tr>
                </thead>
                <tbody>
                {% for zone in zones %}
                    <tr>
                        <td>{{ zone.id }}</td>
                        <td>{{ zone.name }}</td>
                        <td>{{ zone.parent_id }}</td>
                        <td>{{ zone.address1 }}<br>{{ zone.address2 }}<br>{{ zone.subdistricts.name }}, {{ zone.districts.name }}</td>
                        <td width="12%">{{ link_to("offices/edit/" ~ zone.id, '<i class="icon-pencil"></i> Edit', "class": "btn") }}</td>
                        <td width="12%">{{ link_to("offices/delete/" ~ zone.id, '<i class="icon-remove"></i> Delete', "class": "btn") }}</td>
                    </tr>
                {% else %}
                    No office are recorded
                {% endfor %}
                </tbody>
            </table>
        </div>
    </div>
</div>

