using { manoj.db.master, manoj.db.transaction } from '../db/datamodel'; 
using { cappo.CDSViews } from '../db/CDSViews';

service CatalogService @(Path:'CatalogService') {
    @Capabilities : { Insertable, Deletable : false,  }
    entity BusinessPartnerSet as projection on master.businesspartner;
    entity AddressSet         as projection on master.address;
   // @readonly
    entity EmployeeSet        as projection on master.employees;
    entity PurchaseOrderItems as projection on transaction.poitems;
    entity POs      as projection on transaction.purchaseorder{
             *,
             round(GROSS_AMOUNT) as GROSS_AMOUNT : Decimal(10,2),
             Items: redirected to PurchaseOrderItems
}actions{
    action boost();
};


    function largetOrder() returns array of POs;
    entity CProductValuesView as projection on CDSViews.CProductValuesView;

}
