using MainService as service from '../../srv/services';
annotate service.Vendor with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : Supplier,
            Label : 'Supplier',
        },
        {
            $Type : 'UI.DataField',
            Value : SupplierDescription,
            Label : 'SupplierDescription',
        },
        {
            $Type : 'UI.DataField',
            Value : CountryRegion,
            Label : 'CountryRegion',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.CreateVendor',
            Label : 'CreateVendor',
        },
    ],
    UI.SelectionFields : [
        CountryRegion,
    ],
    UI.SelectionPresentationVariant #table : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
                {
                    $Type : 'UI.SelectOptionType',
                    PropertyName : CountryRegion,
                    Ranges : [
                        {
                            Sign : #I,
                            Option : #EQ,
                            Low : 'ID',
                        },
                    ],
                },
            ],
        },
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General',
            ID : 'General',
            Target : '@UI.FieldGroup#General',
        },
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : 'Supplier',
            },
            {
                $Type : 'UI.DataField',
                Value : SupplierDescription,
                Label : 'SupplierDescription',
            },
            {
                $Type : 'UI.DataField',
                Value : CountryRegion,
            },
        ],
    },
);

annotate service.Vendor with {
    CountryRegion @Common.Label : 'CountryRegion'
};

