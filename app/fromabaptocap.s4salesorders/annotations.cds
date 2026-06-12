using SalesService as service from '../../srv/service';
annotate service.Customers with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'customerId',
                Value : customerId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'companyName',
                Value : companyName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'contactName',
                Value : contactName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'address',
                Value : address,
            },
            {
                $Type : 'UI.DataField',
                Label : 'city',
                Value : city,
            },
            {
                $Type : 'UI.DataField',
                Label : 'country',
                Value : country,
            },
            {
                $Type : 'UI.DataField',
                Label : 'phone',
                Value : phone,
            },
            {
                $Type : 'UI.DataField',
                Label : 's4CustomerId',
                Value : s4CustomerId,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : '{i18n>CustomerDetails}',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>SalesOrders}',
            ID : 'i18nSalesOrders',
            Target : 'orders/@UI.LineItem#i18nSalesOrders',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'customerId',
            Value : customerId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'companyName',
            Value : companyName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'contactName',
            Value : contactName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'address',
            Value : address,
        },
        {
            $Type : 'UI.DataField',
            Label : 'city',
            Value : city,
        },
    ],
);

annotate service.S4SalesOrders with @(
    UI.LineItem #i18nSalesOrders : [
        {
            $Type : 'UI.DataField',
            Value : customerId,
            Label : '{i18n>CustomerId}',
        },
        {
            $Type : 'UI.DataField',
            Value : salesOrder,
            Label : '{i18n>SalesOrder}',
        },
        {
            $Type : 'UI.DataField',
            Value : salesOrderDate,
            Label : '{i18n>SalesOrderDate}',
        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Label : '{i18n>Status}',
        },
        {
            $Type : 'UI.DataField',
            Value : totalAmount,
            Label : '{i18n>TotalAmount}',
        },
    ]
);

