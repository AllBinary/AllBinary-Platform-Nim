#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BasicViewData* = ref object of JObject
        GENERICDIR*: string
        USERDIR*: string
        ADDRESSDIR*: string
        BILLINGADDRESSDIR*: string
        SHIPPINGADDRESSDIR*: string
        COMMERCEDIR*: string
        INVENTORYDIR*: string
        BASKETDIR*: string
        ITEMDIR*: string
        MONEYDIR*: string
        SHIPPINGDIR*: string
        ORDERDIR*: string
        ORDEREMAILDIR*: string
        ORDERHISTORYDIR*: string
        ORDERREVIEWDIR*: string
        PAYMENTDIR*: string
        GENERATIONDIR*: string
        PRODUCTSDIR*: string
        IGNOREXMLXSL*: string
        REVIEWORDERVIEWXSL*: string
        ORDERVIEWXSL*: string
        INVENTORYXSL*: string
        BASKETXSL*: string
        CHECKOUTBASKETXSL*: string
        MINIBASKETXSL*: string
        BILLINGADDRESSCHANGEFORMXSL*: string
        BILLINGADDRESSINPUTFORMXSL*: string
        BILLINGADDRESSVIEWXSL*: string
        SHIPPINGADDRESSCHANGEFORMXSL*: string
        SHIPPINGADDRESSINPUTFORMXSL*: string
        SHIPPINGADDRESSVIEWXSL*: string
        NEWTAXADDRESSXSL*: string
        EDITTAXADDRESSXSL*: string
        SHIPPINGMETHODSXSL*: string
        ORDERCUSTOMEREMAILVIEWXSL*: string
        ORDERMANAGEREMAILVIEWXSL*: string
        EDITCUSTOMERXSL*: string
        ORDERHISTORYXSL*: string
        PAYMENTVIEWXSL*: string
        SUMMARYXSL*: string
        PAYMENTGATEWAYOPTIONSXSL*: string
        MAKEPAYMENTVIEWXSL*: string

proc newBasicViewData*(): BasicViewData
proc initBasicViewData*(this: BasicViewData)
proc getInstance*(t: typedesc[BasicViewData]): BasicViewData {.discardable.}


var BasicViewData_instanceValue: BasicViewData
var BasicViewData_instanceSet = false
var BasicViewData_instanceFailed = false
proc instance*(t: typedesc[BasicViewData]): BasicViewData =
    if not BasicViewData_instanceSet:
        BasicViewData_instanceSet = true
        try:
            BasicViewData_instanceValue = newBasicViewData()
        except JException:
            BasicViewData_instanceFailed = true
            raise
    elif BasicViewData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicViewData")
    BasicViewData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicViewData(this: BasicViewData) =
    this.GENERICDIR = "generic/"
    this.USERDIR = jstr(this.GENERICDIR) & jstr("user/")
    this.ADDRESSDIR = jstr(this.USERDIR) & jstr("address/")
    this.BILLINGADDRESSDIR = jstr(this.ADDRESSDIR) & jstr("billing/")
    this.SHIPPINGADDRESSDIR = jstr(this.ADDRESSDIR) & jstr("shipping/")
    this.COMMERCEDIR = jstr(this.USERDIR) & jstr("commerce/")
    this.INVENTORYDIR = jstr(this.COMMERCEDIR) & jstr("inventory/")
    this.BASKETDIR = jstr(this.INVENTORYDIR) & jstr("basket/")
    this.ITEMDIR = jstr(this.INVENTORYDIR) & jstr("item/")
    this.MONEYDIR = jstr(this.COMMERCEDIR) & jstr("money/")
    this.SHIPPINGDIR = jstr(this.COMMERCEDIR) & jstr("shipping/")
    this.ORDERDIR = jstr(this.INVENTORYDIR) & jstr("order/")
    this.ORDEREMAILDIR = jstr(this.ORDERDIR) & jstr("email/")
    this.ORDERHISTORYDIR = jstr(this.ORDERDIR) & jstr("history/")
    this.ORDERREVIEWDIR = jstr(this.ORDERDIR) & jstr("review/")
    this.PAYMENTDIR = jstr(this.MONEYDIR) & jstr("payment/")
    this.GENERATIONDIR = jstr(this.GENERICDIR) & jstr("generation/")
    this.PRODUCTSDIR = jstr(this.GENERICDIR) & jstr("products/")
    this.IGNOREXMLXSL = jstr(this.GENERICDIR) & jstr("ignoreXmlView.xsl")
    this.REVIEWORDERVIEWXSL = jstr(this.ORDERREVIEWDIR) & jstr("reviewOrderView.xsl")
    this.ORDERVIEWXSL = this.REVIEWORDERVIEWXSL
    this.INVENTORYXSL = jstr(this.INVENTORYDIR) & jstr("inventory.xsl")
    this.BASKETXSL = jstr(this.BASKETDIR) & jstr("basket.xsl")
    this.CHECKOUTBASKETXSL = jstr(this.BASKETDIR) & jstr("staticBasket.xsl")
    this.MINIBASKETXSL = jstr(this.BASKETDIR) & jstr("miniBasket.xsl")
    this.BILLINGADDRESSCHANGEFORMXSL = jstr(this.BILLINGADDRESSDIR) & jstr("billingAddressChangeForm.xsl")
    this.BILLINGADDRESSINPUTFORMXSL = jstr(this.BILLINGADDRESSDIR) & jstr("billingAddressInputForm.xsl")
    this.BILLINGADDRESSVIEWXSL = jstr(this.BILLINGADDRESSDIR) & jstr("billingAddressView.xsl")
    this.SHIPPINGADDRESSCHANGEFORMXSL = jstr(this.SHIPPINGADDRESSDIR) & jstr("shippingAddressChangeForm.xsl")
    this.SHIPPINGADDRESSINPUTFORMXSL = jstr(this.SHIPPINGADDRESSDIR) & jstr("shippingAddressInputForm.xsl")
    this.SHIPPINGADDRESSVIEWXSL = jstr(this.SHIPPINGADDRESSDIR) & jstr("shippingAddressView.xsl")
    this.NEWTAXADDRESSXSL = jstr(this.SHIPPINGADDRESSDIR) & jstr("newTaxAddressView.xsl")
    this.EDITTAXADDRESSXSL = jstr(this.SHIPPINGADDRESSDIR) & jstr("editTaxAddressView.xsl")
    this.SHIPPINGMETHODSXSL = jstr(this.SHIPPINGDIR) & jstr("shippingMethods.xsl")
    this.ORDERCUSTOMEREMAILVIEWXSL = jstr(this.ORDEREMAILDIR) & jstr("orderCustomerEmailView.xsl")
    this.ORDERMANAGEREMAILVIEWXSL = jstr(this.ORDEREMAILDIR) & jstr("orderManagerEmailView.xsl")
    this.EDITCUSTOMERXSL = jstr(this.USERDIR) & jstr("editCustomerInputForm.xsl")
    this.ORDERHISTORYXSL = jstr(this.ORDERHISTORYDIR) & jstr("orderHistory.xsl")
    this.PAYMENTVIEWXSL = jstr(this.PAYMENTDIR) & jstr("paymentView.xsl")
    this.SUMMARYXSL = jstr(this.ITEMDIR) & jstr("summary/summary.xsl")
    this.PAYMENTGATEWAYOPTIONSXSL = jstr(this.PAYMENTDIR) & jstr("paymentGatewayOptions.xsl")
    this.MAKEPAYMENTVIEWXSL = jstr(jstr(this.PAYMENTDIR) & jstr("invoice/")) & jstr("makePayment.xsl")
    discard

proc getInstance*(t: typedesc[BasicViewData]): BasicViewData {.discardable.} =
        return BasicViewData.instance

proc initBasicViewData*(this: BasicViewData) =
        this.initFieldsBasicViewData()
        discard

proc newBasicViewData*(): BasicViewData =
    result = jnewNamed(BasicViewData(), "org.allbinary.logic.visual.transform.info.BasicViewData")
    initBasicViewData(result)

when defined(jStaticCheck):
    proc jStaticCheckBasicViewData() {.used.} =
        discard BasicViewData.getInstance()
        discard BasicViewData.instance


when defined(jClinits):
    proc jclinitBasicViewData*() =
        discard BasicViewData.instance


