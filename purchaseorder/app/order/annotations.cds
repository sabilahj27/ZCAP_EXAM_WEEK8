using MainService as service from '../../srv/services';
annotate service.Order with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber,
            Label : '{i18n>Ordernumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : DocumentType,
            Label : '{i18n>Documenttype}',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedDate,
            Label : '{i18n>Createddate}',
        },
        {
            $Type : 'UI.DataField',
            Value : Sent,
            Label : '{i18n>Sent}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.SendToSAPGUI',
            Label : '{i18n>Sendtosapgui}',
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
            Label : '{i18n>General}',
            ID : 'General',
            Target : '@UI.FieldGroup#General',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>OrderItems}',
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
                Label : '{i18n>Ordernumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : DocumentType,
                Label : '{i18n>Documenttype}',
            },
            {
                $Type : 'UI.DataField',
                Value : CompanyCode,
                Label : '{i18n>Companycode}',
            },
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : '{i18n>Supplier}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingOrganization,
                Label : '{i18n>Purchasingorganization}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingGroup,
                Label : '{i18n>Purchasinggroup}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedDate,
                Label : '{i18n>Createddate}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedBy,
                Label : '{i18n>Createdby}',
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
    OrderNumber @Common.Label : '{i18n>Ordernumber}'
};

annotate service.Order with {
    CreatedDate @Common.Label : '{i18n>Createddate}'
};

annotate service.Order with {
    Sent @Common.Label : '{i18n>Sent}'
};

annotate service.OrderItem with @(
    UI.LineItem #OrderItems : [
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : '{i18n>Orderitemnumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>Materialnumber1}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{i18n>Materialdescription1}',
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
            Label : '{i18n>Netprice}',
        },
        {
            $Type : 'UI.DataField',
            Value : Plant,
            Label : '{i18n>Plant}',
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
            Label : '{i18n>Supplier}',
        },
        Common.ValueListWithFixedValues : true,
)};

