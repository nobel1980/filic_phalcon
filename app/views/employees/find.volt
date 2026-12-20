<script language="JavaScript" src="https://cdn.datatables.net/1.10.4/js/jquery.dataTables.min.js" type="text/javascript"></script>
<script language="JavaScript" src="https://cdn.datatables.net/plug-ins/3cfcc339e89/integration/bootstrap/3/dataTables.bootstrap.js" type="text/javascript"></script>

<link rel="stylesheet" type="text/css" href="http://cdn.datatables.net/plug-ins/3cfcc339e89/integration/bootstrap/3/dataTables.bootstrap.css">
<link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/1.5.1/css/buttons.dataTables.min.css">

{{ stylesheet_link('css/bootstrap.min.css') }}
<script type="text/javascript">
    $(document).ready(function() {
         $('#empolyee').DataTable({
            serverSide: true,
            ajax: {
                url: base_path +'/employees/find',
                method: 'POST'
            },
            columns: [
                {data: "name"},
                {data:"designation",searchable: false},
                {data:"emp_id"},
                {data:"office"},
                {data: "mobile", searchable: false},

                {
                    data:   "office_type",
                    render: function ( data, type, row ) {
                        if ( data === 'E' ) {
                            return 'Ekok';
                        } else if(data ==='S'){ return 'Sarbojonin';}
                        return data;
                    }
                },
                {
                    data:   "active",
                    render: function ( data, type, row ) {
                        if ( data === '1' ) {
                            return '<span class="glyphicon glyphicon-ok icon-success"></span>';
                        } else if(data ==='0'){ return '<span class="glyphicon glyphicon-remove"></span>';}
                        return data;
                    }
                },
                {
                    data: "id",
                    render: function(data, type, row, meta){
                        if(type === 'display'){
                            data = '<a class="btn btn-secondary btn-sm active" role="button" aria-pressed="true" href="edit/' + data + '"><i class="icon-pencil"></i></a>';
                        }

                        return data;
                    }
                }
            ]
        });
    });
</script>

<body>
    <div class="container">
        <ul class="pager">
            <li class="previous pull-left">
                {{ link_to("employees/index", "&larr; Go Back") }}
            </li>
            <li class="pull-right">
                {{ link_to("employees/create", "Create") }}
            </li>
        </ul>
        <div class="row">
            <div class="col-md-12">
                <div class="container">
                    <h2 class="right-line pull-left">Find Employee Information</h2>
                </div>
                <hr class="colorgraph">
                <table id="empolyee" class="table table-striped table-bordered" cellspacing="0" width="100%">
                    <thead>
                    <th>Incharge Name</th>
                    <th>Designation</th>
                    <th>Emp ID</th>
                    <th>Office Name</th>
                    <th>Mobile</th>
                    <th>Office Type</th>
                    <th>Active</th>
                    <th></th>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
<style>
    .icon-success {
        color: #5CB85C;
    }
</style>