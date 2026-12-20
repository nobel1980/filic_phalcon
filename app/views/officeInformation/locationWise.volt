<?php
$division = unique_value_array($office,'div_id', 'division');
//print_r($division);exit;
?>
<main class="main-content">
    <div class ="container">
        <div class="row margin-top">
            <div class="col-lg-12 col-sm-12 col-md-12">
                <div class="btn-pref btn-group btn-group-justified btn-group-lg" role="group" aria-label="...">

                   <?php
                   $i=0;
                     foreach($division as $id=>$name)
                    {
                    if($i>0)
                        {
                         echo " <div class='btn-group' role='group'>
                            <button type='button' id='stars' class='btn btn-default' href='#tab".$id."' data-toggle='tab'><span class='glyphicon glyphicon-book' aria-hidden='true'></span>
                                <div class='hidden-xs'>".$name."</div>
                            </button>
                        </div>";
                        }
                    else
                        {
                        echo " <div class='btn-group' role='group'>
                            <button type='button' id='stars' class='btn btn-filic' href='#tab".$id."' data-toggle='tab'><span class='glyphicon glyphicon-book' aria-hidden='true'></span>
                                <div class='hidden-xs'>".$name."</div>
                            </button>
                        </div>";
                        }

                    $i++;
                    }
                   ?>
                </div>

                <div class="margin-top">
                    <div class="tab-content">
                        <?php
                        $i = 0;
                        foreach($division as $id=>$name)
                        {
                        if($i>0)
                           {
                           echo "<div class='tab-pane fade in' id='tab".$id."'>";
                            }
                        else
                            {
                            echo "<div class='tab-pane fade in active' id='tab".$id."'>";
                            }
                                echo "<div class='row'>";
                                    foreach($office as $off)
                                    {
                                    if($off['div_id'] == $id)
                                        {
                                        echo "<div class='col-md-4'>
                                            <div class='panel panel-default office-info'>
                                                <div class='panel-heading'><i class='glyphicon glyphicon-home'>
                                                        <strong> " .$off['name']. "</strong>
                                                    </i></div>
                                                <div class='panel-body'>
                                                    <address>
                                                        " .$off['address1']. "<br>
                                                        " .$off['address2']. "<br>
                                                        " .$off['subdistrict']. "<br>
                                                        " .$off['district']. "<br>
                                                        ";
                                                        if (( isset($off['phone']) != null && !empty($off['phone']) ) && ( isset($off['phone2']) != null && !empty($off['phone2']))){
                                                            echo " <i class='glyphicon glyphicon-earphone'> ".$off['phone'].', ' .$off['phone2']."</i><br> ";
                                                        }elseif( isset($off['phone2']) != null ){
                                                        echo " <i class='glyphicon glyphicon-earphone'> ".$off['phone']."</i><br> ";
                                                        }elseif( isset($off['phone']) != null ){
                                                            echo " <i class='glyphicon glyphicon-earphone'> ".$off['phone2']."</i><br> ";
                                                        }
                                                        echo " <i class='glyphicon glyphicon-envelope'> ".$off['email']."</i><br> ";
                                                        echo " <a href='javascript:void(0);' data-id= " .$off['id']. " onclick='officeIncharge(this);' id =" .$off['id']. " data-toggle='modal' data-target='#modalIncharge'> <h5><i class='glyphicon glyphicon-user'></i>View Incharge Information</h5> </a> ";
                                                        echo " <a href='javascript:void(0);' data-id= " .$off['id']. " onclick='officemap(this);' id =" .$off['id']. " data-toggle='modal' data-target='#modalMap'> <h5><i class='glyphicon glyphicon-map-marker'></i>View Map</h5> </a> ";
                                                    echo "</address>
                                                </div>
                                            </div>
                                        </div>";
                                        }
                                    }
                                echo "   </div>
                            </div>";
                            $i++;
                            }
                            ?>
                        </div>
                    </div>
            </div>
        </div>
    </div>
</main>

<!--Modal for Office Incharge -->
<div id="modalIncharge" class="modal fade" role="dialog" data-keyboard="static"  aria-hidden="true" style="display: none">
    <div class="modal-dialog">
        <div id="modalContent" class="modal-content">
        </div>
    </div>
</div>

<!-- Modal Map-->
<div id="modalMap" class="modal fade" role="dialog" data-keyboard="static"  aria-hidden="true" style="display: none">
    <div class="modal-dialog">
        <!-- Modal content-->
        <div class="modal-content">
            <div class="modal-header modal-header-success">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title"></h4>
                <span></span>
            </div>
            <div class="modal-body director">
                <div class="thumbnail">

                </div>

                <div id="modalContent">
                    <div id="map"></div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-success" data-dismiss="modal">Close</button>
            </div>
        </div>

    </div>
</div>

<?php
function unique_value_array($arr,$key_str,$val_str)
{
    $new_arr;
    $i=0;
    foreach($arr as $key => $val) {
        $new_arr[$val[$key_str]] = $val[$val_str];
        $i++;
        }
        return $uniq_arr = array_unique($new_arr);
        }
?>

<script>
    var customLabel = {
        restaurant: {
            label: 'R'
        },
        bar: {
            label: 'B'
        }
    };

    function initMap() {
        var map = new google.maps.Map(document.getElementById('map'), {
            center: new google.maps.LatLng(23.661, 90.537),
            zoom: 10
        });
        var infoWindow = new google.maps.InfoWindow;

        // Change this depending on the name of your PHP or XML file
        downloadUrl('/filic_phalcon/OfficeInformation/map', function(data) {
            //alert(data.responseXML);
            var xml = data.responseXML;
            //alert(xml);
            var markers = xml.documentElement.getElementsByTagName('marker');
            Array.prototype.forEach.call(markers, function(markerElem) {
                var id = markerElem.getAttribute('id');
                var name = markerElem.getAttribute('name');
                var address = markerElem.getAttribute('address1');

                var type = markerElem.getAttribute('type');
                var point = new google.maps.LatLng(
                        parseFloat(markerElem.getAttribute('lat')),
                        parseFloat(markerElem.getAttribute('lng')));

                var infowincontent = document.createElement('div');
                var strong = document.createElement('strong');
                strong.textContent = name
                infowincontent.appendChild(strong);
                infowincontent.appendChild(document.createElement('br'));

                var text = document.createElement('text');
                text.textContent = address
                infowincontent.appendChild(text);
                var icon = customLabel[type] || {};
                var marker = new google.maps.Marker({
                    map: map,
                    position: point,
                    label: icon.label
                });
                marker.addListener('click', function() {
                    infoWindow.setContent(infowincontent);
                    infoWindow.open(map, marker);
                });

            });

            var markerCluster = new MarkerClusterer(map, markers,
                    {imagePath: 'https://developers.google.com/maps/documentation/javascript/examples/markerclusterer/m'});
        });
    }



    function downloadUrl(url, callback) {
        var request = window.ActiveXObject ?
                new ActiveXObject('Microsoft.XMLHTTP') :
                new XMLHttpRequest;

        request.onreadystatechange = function() {
            if (request.readyState == 4) {
                request.onreadystatechange = doNothing;
                callback(request, request.status);
            }
        };

        request.open('GET', url, true);
        request.send(null);
    }

    function doNothing() {}
</script>
<script src="https://developers.google.com/maps/documentation/javascript/examples/markerclusterer/markerclusterer.js">
</script>
<script async defer
        src="https://maps.googleapis.com/maps/api/js?key=AIzaSyB_IGknRaIrdmIxeXfxjhVoEpzL9JgqLFU&callback=initMap">
</script>