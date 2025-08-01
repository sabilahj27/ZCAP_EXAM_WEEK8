using MainService as service from '../../srv/services';
annotate service.Order with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber,
            Label : 'OrderNumber',
        },
        {
            $Type : 'UI.DataField',
            Value : DocumentType,
            Label : 'DocumentType',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedDate,
            Label : 'CreatedDate',
        },
        {
            $Type : 'UI.DataField',
            Value : Sent,
            Label : 'Sent',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.SendToSAPGUI',
            Label : 'SendToSAPGUI',
        },
    ],
    UI.SelectionFields : [
        OrderNumber,
        CreatedDate,
        Sent,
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
            Label : 'Order Items',
            ID : 'OrderItems',
            Target : 'OrderItem/@UI.LineItem#OrderItems',
        },
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrderNumber,
            },
            {
                $Type : 'UI.DataField',
                Value : DocumentType,
                Label : 'DocumentType',
            },
            {
                $Type : 'UI.DataField',
                Value : CompanyCode,
                Label : 'CompanyCode',
            },
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : 'Supplier',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingOrganization,
                Label : 'PurchasingOrganization',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingGroup,
                Label : 'PurchasingGroup',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedDate,
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedBy,
                Label : 'CreatedBy',
            },
        ],
    },
    UI.HeaderInfo : {
        TypeImageUrl : 'sap-icon://customer-order-entry',
        TypeName : '',
        TypeNamePlural : '',
    },
);

annotate service.Order with {
    OrderNumber @Common.Label : 'OrderNumber'
};

annotate service.Order with {
    CreatedDate @Common.Label : 'CreatedDate'
};

annotate service.Order with {
    Sent @Common.Label : 'Sent'
};

annotate service.OrderItem with @(
    UI.LineItem #OrderItems : [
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
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : 'MaterialDescription',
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
    ]
);

annotate service.Order with {
    Supplier @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Vendor',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Supplier,
                    ValueListProperty : 'Supplier',
                },
            ],
            Label : 'Supplier',
        },
        Common.ValueListWithFixedValues : true,
)};

