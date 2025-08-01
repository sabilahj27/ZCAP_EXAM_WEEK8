using MainService as service from '../../srv/services';
annotate service.Vendor with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : Supplier,
            Label : '{i18n>Supplier}',
        },
        {
            $Type : 'UI.DataField',
            Value : SupplierDescription,
            Label : '{i18n>Supplierdescription}',
        },
        {
            $Type : 'UI.DataField',
            Value : CountryRegion,
            Label : '{i18n>Countryregion}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.CreateVendor',
            Label : '{i18n>Createvendor}',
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
            Label : '{i18n>General}',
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
                Label : '{i18n>Supplier}',
            },
            {
                $Type : 'UI.DataField',
                Value : SupplierDescription,
                Label : '{i18n>Supplierdescription}',
            },
            {
                $Type : 'UI.DataField',
                Value : CountryRegion,
                Label : '{i18n>Countryregion}',
            },
        ],
    },
);

annotate service.Vendor with {
    CountryRegion @Common.Label : '{i18n>Countryregion}'
};

