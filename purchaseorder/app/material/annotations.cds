using MainService as service from '../../srv/services';
annotate service.Material with @(
    UI.LineItem : [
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
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.CreateMaterial',
            Label : 'CreateMaterial',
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
                Value : MaterialNumber,
                Label : 'MaterialNumber',
            },
            {
                $Type : 'UI.DataField',
                Value : Language,
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : 'MaterialDescription',
            },
        ],
    },
);

annotate service.Material with {
    Language @Common.Label : 'Language'
};

