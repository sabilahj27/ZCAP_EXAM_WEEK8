using MainService as service from '../../srv/services';
annotate service.Material with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>Materialnumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{i18n>Materialdescription}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.CreateMaterial',
            Label : '{i18n>Creatematerial}',
        },
    ],
    UI.SelectionFields : [
        Language,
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
                    PropertyName : Language,
                    Ranges : [
                        {
                            Sign : #I,
                            Option : #EQ,
                            Low : 'EN',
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
                Value : MaterialNumber,
                Label : '{i18n>Materialnumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : Language,
                Label : '{i18n>Language}',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : '{i18n>Materialdescription}',
            },
        ],
    },
);

annotate service.Material with {
    Language @Common.Label : '{i18n>Language}'
};

