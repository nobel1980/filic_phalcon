{{ content() }}

<ul class="pager">
    <li class="previous pull-left">
        {{ link_to("incharges/index", "&larr; Go Back") }}
    </li>
</ul>

<ul id="sortable">
    {% for incharge in incharge %}
        <li id="level-{{ incharge.id }}">{{ incharge.level }} - {{ incharge.name }} </li>
    {% endfor %}
</ul>


{#Update Incharge position level#}
<script type="text/javascript">
    $(document).ready(function () {
        $('ul').sortable({
            axis: 'y',
            cursor: 'move',
            smooth:         false,
            opacity:        0.7,
            tolerance:      'pointer',
            stop: function (event, ui) {
                var data = $(this).sortable('serialize');
                $.ajax({
                    data: data,
                    type: 'POST',
                    url: base_path + "incharges/sortUpdate"
                });
            }
        });
    });
</script>

<style>
     ul {list-style-type: none;}
</style>
