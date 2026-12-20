<script language="JavaScript" src="https://cdn.datatables.net/1.10.4/js/jquery.dataTables.min.js" type="text/javascript"></script>
<script language="JavaScript" src="https://cdn.datatables.net/plug-ins/3cfcc339e89/integration/bootstrap/3/dataTables.bootstrap.js" type="text/javascript"></script>

<link rel="stylesheet" type="text/css" href="http://cdn.datatables.net/plug-ins/3cfcc339e89/integration/bootstrap/3/dataTables.bootstrap.css">
<link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/1.5.1/css/buttons.dataTables.min.css">

{{ stylesheet_link('css/bootstrap.min.css') }}
<script type="text/javascript">
    $(document).ready(function() {
         $('#office').DataTable({
            serverSide: true,
            ajax: {
                url: base_path +'/offices/find',
                method: 'POST'
            },
            columns: [
                {data: "name"},
                {data:"address"},
                {data:"thana"},
                {data:"district"},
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
                {{ link_to("offices/index", "&larr; Go Back") }}
            </li>
            <li class="pull-right">
                {{ link_to("offices/create", "Create") }}
            </li>
        </ul>
        <div class="row">
            <div class="col-md-12">
                <div class="container">
                    <h2 class="right-line pull-left">Find Office Information</h2>
                </div>
                <hr class="colorgraph">
                <table id="office" class="table table-striped table-bordered" cellspacing="0" width="100%">
                    <thead>
                    <th>Office Name</th>
                    <th>Address</th>
                    <th>Upazila/Thana</th>
                    <th>District</th>
                    <th></th>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
