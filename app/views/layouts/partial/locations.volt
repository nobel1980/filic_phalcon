{{ '<?xml version="1.0"?>' }}
<markers>
{% for add in add %}
    <marker id="{{ add.id }}"
            name="{{ add.name }}" address="{{ add.address1 }}, {{ add.address2 }}" email="{{ add.email }}" type="{{ add.office_type_id }}" lat="{{ add.lat }}" lng="{{ add.lng }}"/>
{% endfor %}
</markers>

