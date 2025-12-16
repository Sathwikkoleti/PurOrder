namespace Purchase.db;

using { managed } from '@sap/cds/common';

entity PoHeader : managed {
    @mandatory
    key po_id         : String(9) @assert.format : '^po-[0-9]{6}$';
    @mandatory
    supplierId        : String(9) @assert.format : '^sid-[0-9]{3}-[A-Za-z]{1}$';
    @mandatory
    supplierName      : String(20);
    @mandatory
    poNumber          : String(5);
    @mandatory
    poDate            : Date;
    currency          : String(3) @assert.format : '^[A-Z]{3}$';
    paymentTerms      : String(10);
    deliveryDate      : Date;
    totalAmount       : Decimal(15,2);
    status            : String(20) default 'InProcess';
    incoterms         : String(30);
    shippingAddress   : String(200);
    billingAddress    : String(200);
    contactPerson     : String(20);
    contactEmail      : String(40);
    contactPhone      : String(10) @assert.format : '^[0-9]{10}$';
    priority          : String(10);
    approvalStatus    : String(20);
    remarks           : String @assert.format : '^[0-9A-Za-z ]+$';
    discount          : Integer;
    taxAmount         : Decimal(15,2);

    to_items : Association to many PoItems on to_items.parent = $self
}

entity PoItems  {

    @mandatory
    key poi_id        : String(9) @assert.format : '^poi-[0-9]{5}$';
    parent            : Association to PoHeader;
    @mandatory
    materialId        : String(7) @assert.format : '^mid-[0-9]{3}$';
    materialCode      : String(50);
    materialDesc      : String(120);
    quantity          : Decimal(15,3);
    uom               : String(2) @assert.format : '^[A-Z]{2}$';
    unitPrice         : Decimal(15,2);
    amount            : Decimal(15,2);
    taxRate           : Decimal(10,2);
    discount          : Decimal(10,2);
    deliveryDate      : Date;
    storageLocation   : String(50);
    batchNumber       : String(10) @assert.format : '^Bn-[A-Za-z0-9]{7}$';
    manufacturer      : String(100);
    category          : String(50);
    hsCode            : String(50);
    countryOfOrigin   : String(50);
    remarks           : String(255);

}

