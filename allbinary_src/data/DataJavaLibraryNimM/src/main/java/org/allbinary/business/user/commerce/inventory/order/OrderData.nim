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
# package org.allbinary.business.user.commerce.inventory.order

{.warning[UnusedImport]: off.}
import allbinary_java

type
    OrderData* = ref object of JObject

proc newOrderData*(): OrderData

var OrderData_ORDERSValue: string
var OrderData_ORDERSSet = false
proc ORDERS*(t: typedesc[OrderData]): string =
    if not OrderData_ORDERSSet:
        OrderData_ORDERSSet = true
        OrderData_ORDERSValue = "ORDERS"
    OrderData_ORDERSValue

var OrderData_ORDERValue: string
var OrderData_ORDERSet = false
proc ORDER*(t: typedesc[OrderData]): string =
    if not OrderData_ORDERSet:
        OrderData_ORDERSet = true
        OrderData_ORDERValue = "ORDER"
    OrderData_ORDERValue

var OrderData_IDValue: string
var OrderData_IDSet = false
proc ID*(t: typedesc[OrderData]): string =
    if not OrderData_IDSet:
        OrderData_IDSet = true
        OrderData_IDValue = "ORDER_ID"
    OrderData_IDValue

var OrderData_CUSTOMERCOMMENTValue: string
var OrderData_CUSTOMERCOMMENTSet = false
proc CUSTOMERCOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_CUSTOMERCOMMENTSet:
        OrderData_CUSTOMERCOMMENTSet = true
        OrderData_CUSTOMERCOMMENTValue = "ORDER_CUSTOMER_COMMENT"
    OrderData_CUSTOMERCOMMENTValue

var OrderData_CUSTOMERCANCELCOMMENTValue: string
var OrderData_CUSTOMERCANCELCOMMENTSet = false
proc CUSTOMERCANCELCOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_CUSTOMERCANCELCOMMENTSet:
        OrderData_CUSTOMERCANCELCOMMENTSet = true
        OrderData_CUSTOMERCANCELCOMMENTValue = "ORDER_CUSTOMER_CANCEL_COMMENT"
    OrderData_CUSTOMERCANCELCOMMENTValue

var OrderData_STORECOMMENTValue: string
var OrderData_STORECOMMENTSet = false
proc STORECOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_STORECOMMENTSet:
        OrderData_STORECOMMENTSet = true
        OrderData_STORECOMMENTValue = "ORDER_STORE_COMMENT"
    OrderData_STORECOMMENTValue

var OrderData_STORECANCELCOMMENTValue: string
var OrderData_STORECANCELCOMMENTSet = false
proc STORECANCELCOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_STORECANCELCOMMENTSet:
        OrderData_STORECANCELCOMMENTSet = true
        OrderData_STORECANCELCOMMENTValue = "ORDER_STORE_CANCEL_COMMENT"
    OrderData_STORECANCELCOMMENTValue



proc initOrderData*(this: OrderData) =
    discard

proc newOrderData*(): OrderData =
    result = OrderData()
    initOrderData(result)

