<main class="main-content">
    <div class ="container">
        <div class="row margin-top">
            <div id="map"></div>
        </div>
    </div>
</main>


<style>
    #map {
        height: 400px;
        width: 100%;
    }
</style>

<script>

    function initMap() {

        var map = new google.maps.Map(document.getElementById('map'), {
            zoom: 8,
            center: {lat: 23.520, lng: 90.240}
        });

        // Create an array of alphabetical characters used to label the markers.
        var labels = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

        var markers = locations.map(function(location, i) {
            return new google.maps.Marker({
                position: location,
                label: labels[i % labels.length]
            });
        });

        // Add a marker clusterer to manage the markers.
        var markerCluster = new MarkerClusterer(map, markers,
                {imagePath: 'https://developers.google.com/maps/documentation/javascript/examples/markerclusterer/m'});
    }
    var locations = [
        {lat: 23.730654, lng: 90.410230},
        {lat: 23.740654, lng: 90.410230},
        {lat: 23.730654, lng: 90.411230},
        {lat: 23.732654, lng: 90.415230},
        {lat: 23.737654, lng: 90.413230}
    ]
</script>
<script src="https://developers.google.com/maps/documentation/javascript/examples/markerclusterer/markerclusterer.js">
</script>
<script async defer
        src="https://maps.googleapis.com/maps/api/js?key=AIzaSyB_IGknRaIrdmIxeXfxjhVoEpzL9JgqLFU&callback=initMap">
</script>