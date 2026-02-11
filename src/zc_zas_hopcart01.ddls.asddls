@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZAS_HOPCART01'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_ZAS_HOPCART01
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_ZAS_HOPCART01
  association [1..1] to ZR_ZAS_HOPCART01 as _BaseEntity on $projection.ORDERUUID = _BaseEntity.ORDERUUID
{
  key OrderUUID,
  OrderID,
  OrderedItem,
  @Semantics: {
    Amount.Currencycode: 'Currency'
  }
  Price,
  @Semantics: {
    Amount.Currencycode: 'Currency'
  }
  TotalPrice,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Currency,
  OrderQuantity,
  DeliveryDate,
  OverallStatus,
  Notes,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  PurchaseRequisition,
  PrCreationDate,
  _BaseEntity
}
