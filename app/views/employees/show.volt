{{ stylesheet_link('css/datatables.min.css') }}
{{ content() }}

<script type="text/javascript">
    $(document).ready(function() {
        var ajax_url = "{{ url('employees/get_data')}}";
        $('#example tfoot th').each( function () {
            var title = $('#example thead th').eq( $(this).index() ).text();
            $(this).html( '<input type="text" placeholder="Search '+title+'" />' );
        } );

        var table = $('#example').DataTable( {

            "bStateSave": true,
            "bProcessing": true,
            "bServerSide": true,
            "sAjaxSource": ajax_url,
            sPlaceHolder : 'head:before',
            columns: [
                {data: "name"},
                {data: "Designation"}
            ],
            "bPaginate": true,
            "pagingType": "full_numbers",
            dom: 'T<"top"pf>Brt<"bottom"i>p<"clear"l>',
            buttons: [
                'print', 'copy', 'excel', {
                    extend: 'pdf',
                    title: $('#report_title').text()
                }
            ]
        });
        table.columns().every( function () {
            var that = this;

            $( 'input', this.footer() ).on( 'keyup change', function () {
                if ( that.search() !== this.value ) {
                    that
                            .search( this.value )
                            .draw();
                }
            } );
        } );
    });
</script>
<ul class="pager">
    <li class="previous pull-left">
        {{ link_to("employees/index", "&larr; Go Back") }}
    </li>
</ul>

<!-- Main content -->
<section class="content">
    <div class="box-header">
        <div class="box-name">
            <i class="fa fa-linux"></i>
            <span id="report_title">
                 <h4>Find an office</h4>
            </span>
        </div>
        <div class="no-move"></div>
    </div>
    <table class="table table-bordered table-striped" align="center" id="example">
        <thead>
        <tr>
            <th>Id</th>
            <th>Name</th>
            <th>Designation</th>
        </tr>
        </thead>
        <tbody>
        </tbody>
</section><!-- /.content -->
{{ javascript_include("js/datatables.min.js") }}