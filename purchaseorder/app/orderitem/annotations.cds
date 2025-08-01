using MainService as service from '../../srv/services';
annotate service.OrderItem with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber_OrderNumber,
            Label : 'OrderNumber_OrderNumber',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : 'OrderItemNumber',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : 'MaterialNumber',
        },
    ],
    UI.SelectionFields : [
        OrderNumber_OrderNumber,
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General',
            ID : 'General',
            Target : '@UI.FieldGroup#General',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Material',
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
            },
            {
                $Type : 'UI.DataField',
                Value : OrderItemNumber,
            },
            {
                $Type : 'UI.DataField',
                Value : Quantity,
                Label : 'Quantity',
            },
            {
                $Type : 'UI.DataField',
                Value : Unit,
                Label : 'Unit',
            },
            {
                $Type : 'UI.DataField',
                Value : NetPrice,
                Label : 'NetPrice',
            },
            {
                $Type : 'UI.DataField',
                Value : Plant,
                Label : 'Plant',
            },
        ],
    },
    UI.FieldGroup #Material : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : MaterialNumber,
                Label : 'MaterialNumber',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : 'MaterialDescription',
            },
        ],
    },
);

annotate service.OrderItem with {
    OrderItemNumber @Common.Label : 'OrderItemNumber'
};

annotate service.OrderItem with {
    OrderNumber @Common.Label : 'OrderNumber_OrderNumber'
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
            Label : 'Material Number',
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
            Label : 'Unit',
        },
        Common.ValueListWithFixedValues : true,
)};

