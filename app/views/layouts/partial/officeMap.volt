{{ '<?xml version="1.0"?>' }}
<markers>
{% for ad in add %}
    <marker id="{{ ad.id }}" name="{{ ad.address1 }}" address="{{ ad.address2 }}" lat="{{ ad.lat }}" lng="{{ ad.lng }}"/>
{% endfor %}
</markers>
