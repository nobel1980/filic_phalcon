<script language="JavaScript" src="https://cdn.datatables.net/1.10.4/js/jquery.dataTables.min.js" type="text/javascript"></script>
<script language="JavaScript" src="https://cdn.datatables.net/plug-ins/3cfcc339e89/integration/bootstrap/3/dataTables.bootstrap.js" type="text/javascript"></script>

<link rel="stylesheet" type="text/css" href="http://cdn.datatables.net/plug-ins/3cfcc339e89/integration/bootstrap/3/dataTables.bootstrap.css">
<script type="text/javascript">
    $(document).ready(function() {
        $('#branchOffice').DataTable({
            serverSide: true,
            ajax: {
                url: base_path +'/OfficeInformation/branchOffice',
                method: 'POST'
            },
            columns: [
                {data: "name"},
                {data:"incharge"},
                {data: "mobile", searchable: false},
                {data: "address"}
            ]
        });
    });
</script>

<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="container">
                    <h2 class="right-line pull-left">Find Branch Office</h2>
                </div>
                <hr class="colorgraph">
                <table id="branchOffice" class="table table-striped table-bordered" cellspacing="0" width="100%">
                    <thead>
                    <th>Org. Name</th>
                    <th>Incharge Name</th>
                    <th>Mobile</th>
                    <th>Address</th>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>