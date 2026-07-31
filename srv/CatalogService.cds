using { manoj.db.master, manoj.db.transaction } from '../db/datamodel'; 
using { cappo.CDSViews } from '../db/CDSViews';

service CatalogService @(Path:'CatalogService') {
    entity BusinessPartnerSet as projection on master.businesspartner;
    entity AddressSet         as projection on master.address;
    entity EmployeeSet        as projection on master.employees;
    entity PurchaseOrderItems as projection on transaction.poitems;
    entity POs      as projection on transaction.purchaseorder{
             *,
             Items: redirected to PurchaseOrderItems
    }; 

    entity CProductValuesView as projection on CDSViews.CProductValuesView;

}
