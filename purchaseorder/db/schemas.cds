namespace db.schema;

entity Order {
        @mandatory
    key OrderNumber            : String(10);

        @mandatory
        @assert.format: '^[A-Z]+$'
        DocumentType           : String(4) default 'NB';

        @mandatory
        CompanyCode            : Integer;

        @mandatory
        Supplier               : String(10);

        @mandatory
        PurchasingOrganization : String(4);

        @mandatory
        PurchasingGroup        : String(3);

        @mandatory
        CreatedDate            : Date;

        @readonly
        CreatedBy              : String = '49230'; // Default to my Employee ID

        OrderItem              : Composition of many OrderItem
                                     on OrderItem.OrderNumber = $self;

        @readonly
        Sent                   : Boolean default false;
}

entity OrderItem {
    key OrderNumber         : Association to one Order;
    key OrderItemNumber     : Integer;

        MaterialNumber      : String(40);

        @readonly
        MaterialDescription : String;

        @assert.range: [0, ]
        Quantity            : Double;

        Unit                : String(2);

        @assert.range: [0, ]
        NetPrice            : Double;

        Plant               : String(4);

}

entity Material {

        @readonly
    key MaterialNumber      : String(40);

        @readonly
    key Language            : String(2);

        MaterialDescription : String;
}

entity Vendor {
        @readonly
    key Supplier            : String(10);

        @readonly
        SupplierDescription : String;

        CountryRegion       : String(3);
}

entity Unit {
    key Name : String(2);
}
