namespace cappo;
 
using { manoj.db.master, manoj.db.transaction } from './datamodel';

context CDSViews {
    define View ![POWroklist] as
    select from transaction.purchaseorder {
        key PO_ID as ![PurchaseOrderID],
        key Items.PO_ITEM_POS as ![ItemPos],
        PARTNER_GUID.BP_ID as ![PartnedId],
        PARTNER_GUID.COMPANY_NAME as ![CompanyName],
        GROSS_AMOUNT as ![GrossAmount],
        NET_AMOUNT  as ![NetAmount],
        TAX_AMOUNT as![TaxAmount],
        CURRENCY_CODE as![CurrencyCode],
        OVERALL_STATUS as ![Status],
        Items.PRODUCT_GUID.PRODUCT_ID as ![ProductId],
        Items.PRODUCT_GUID.DESCRIPTION as ![ProductName],
        PARTNER_GUID.ADDRESS_GUID.CITY as ![City],
        PARTNER_GUID.ADDRESS_GUID.COUNTRY as ![Country]
        };
    define View![ProductValueHelp] as
     select from master.product{
        @EndUserText.label:[
        {
            language: 'EN',
            text: 'Product Id'
        },
        {
            language: 'DE',
            text: 'Prodekt Id'
        },
        
         ]

        PRODUCT_ID as ![ProductId],
        DESCRIPTION as ![Descrption]
     };

    define  View![ItemView] as
    select from transaction.poitems{
        PARENT_KEY.PARTNER_GUID.NODE_KEY as ![CustomerId],
        PRODUCT_GUID.NODE_KEY as ![ProductId],
        CURRENCY_CODE as ![CurrencyCode],
        GROSS_AMOUNT as ![GroosAmount],
        NET_AMOUNT as ![NetAmount],
        TAX_AMOUNT as ![TaxAmount],
        PARENT_KEY.OVERALL_STATUS as ![Status]
    };

    define view ProductView as select from master.product
    //Mixin is a keyword to define loose coupling
    //which will never load items data for product rather load on demand
    mixin{
        //View on view
        PO_ORDER: Association[*] to ItemView on PO_ORDER.ProductId = $projection.ProductId
    } into {
        NODE_KEY as ![ProductId],
        DESCRIPTION as ![Description],
        CATEGORY as ![Category],
        PRICE as ![Price],
        SUPPLIER_GUID.BP_ID as ![SupplierId],
        SUPPLIER_GUID.COMPANY_NAME as ![SupplierName],
        SUPPLIER_GUID.ADDRESS_GUID.CITY as ![City],
        SUPPLIER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
        //exposed association, at runtime in odata we will see a link to load
        //dependent data
        PO_ORDER as ![ToItems]
    };
   
   define view CProductValuesView as 
      select from ProductView{
        ProductId,
        Country,
        round(sum(ToItems.GroosAmount),2 ) as ![TotalPurchaseAmount]: Decimal(15,2), 
        ToItems.CurrencyCode as![CurrencyCode]
      } group by ProductId, Country, ToItems.CurrencyCode
      
}