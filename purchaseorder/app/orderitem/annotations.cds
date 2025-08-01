using MainService as service from '../../srv/services';
annotate service.OrderItem with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber_OrderNumber,
            Label : '{i18n>Ordernumberordernumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : '{i18n>Orderitemnumber1}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>Materialnumber2}',
        },
    ],
    UI.SelectionFields : [
        OrderNumber_OrderNumber,
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>General}',
            ID : 'General',
            Target : '@UI.FieldGroup#General',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Material}',
            ID : 'Material',
            Target : '@UI.FieldGroup#Material',
        },
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrderNumber_OrderNumber,
                Label : '{i18n>Ordernumberordernumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : OrderItemNumber,
                Label : '{i18n>Orderitemnumber2}',
            },
            {
                $Type : 'UI.DataField',
                Value : Quantity,
                Label : '{i18n>Quantity}',
            },
            {
                $Type : 'UI.DataField',
                Value : Unit,
                Label : '{i18n>Unit}',
            },
            {
                $Type : 'UI.DataField',
                Value : NetPrice,
                Label : '{i18n>Netprice1}',
            },
            {
                $Type : 'UI.DataField',
                Value : Plant,
                Label : '{i18n>Plant}',
            },
        ],
    },
    UI.FieldGroup #Material : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : MaterialNumber,
                Label : '{i18n>Materialnumber3}',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : '{i18n>Materialdescription2}',
            },
        ],
    },
);

annotate service.OrderItem with {
    OrderItemNumber @Common.Label : 'OrderItemNumber'
};

annotate service.OrderItem with {
    OrderNumber @Common.Label : '{i18n>Ordernumberordernumber}'
};

annotate service.OrderItem with {
    MaterialNumber @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Material',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : MaterialNumber,
                    ValueListProperty : 'MaterialNumber',
                },
            ],
            Label : '{i18n>MaterialNumber}',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.OrderItem with {
    Unit @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Unit',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Unit,
                    ValueListProperty : 'Name',
                },
            ],
            Label : '{i18n>Unit}',
        },
        Common.ValueListWithFixedValues : true,
)};

