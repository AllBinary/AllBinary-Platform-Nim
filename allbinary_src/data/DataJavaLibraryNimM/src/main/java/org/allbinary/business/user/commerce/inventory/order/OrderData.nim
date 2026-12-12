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
var OrderData_ORDERSFailed = false
proc ORDERS*(t: typedesc[OrderData]): string =
    if not OrderData_ORDERSSet:
        OrderData_ORDERSSet = true
        try:
            OrderData_ORDERSValue = "ORDERS"
        except JException:
            OrderData_ORDERSFailed = true
            raise
    elif OrderData_ORDERSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderData")
    OrderData_ORDERSValue

var OrderData_ORDERValue: string
var OrderData_ORDERSet = false
var OrderData_ORDERFailed = false
proc ORDER*(t: typedesc[OrderData]): string =
    if not OrderData_ORDERSet:
        OrderData_ORDERSet = true
        try:
            OrderData_ORDERValue = "ORDER"
        except JException:
            OrderData_ORDERFailed = true
            raise
    elif OrderData_ORDERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderData")
    OrderData_ORDERValue

var OrderData_IDValue: string
var OrderData_IDSet = false
var OrderData_IDFailed = false
proc ID*(t: typedesc[OrderData]): string =
    if not OrderData_IDSet:
        OrderData_IDSet = true
        try:
            OrderData_IDValue = "ORDER_ID"
        except JException:
            OrderData_IDFailed = true
            raise
    elif OrderData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderData")
    OrderData_IDValue

var OrderData_CUSTOMERCOMMENTValue: string
var OrderData_CUSTOMERCOMMENTSet = false
var OrderData_CUSTOMERCOMMENTFailed = false
proc CUSTOMERCOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_CUSTOMERCOMMENTSet:
        OrderData_CUSTOMERCOMMENTSet = true
        try:
            OrderData_CUSTOMERCOMMENTValue = "ORDER_CUSTOMER_COMMENT"
        except JException:
            OrderData_CUSTOMERCOMMENTFailed = true
            raise
    elif OrderData_CUSTOMERCOMMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderData")
    OrderData_CUSTOMERCOMMENTValue

var OrderData_CUSTOMERCANCELCOMMENTValue: string
var OrderData_CUSTOMERCANCELCOMMENTSet = false
var OrderData_CUSTOMERCANCELCOMMENTFailed = false
proc CUSTOMERCANCELCOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_CUSTOMERCANCELCOMMENTSet:
        OrderData_CUSTOMERCANCELCOMMENTSet = true
        try:
            OrderData_CUSTOMERCANCELCOMMENTValue = "ORDER_CUSTOMER_CANCEL_COMMENT"
        except JException:
            OrderData_CUSTOMERCANCELCOMMENTFailed = true
            raise
    elif OrderData_CUSTOMERCANCELCOMMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderData")
    OrderData_CUSTOMERCANCELCOMMENTValue

var OrderData_STORECOMMENTValue: string
var OrderData_STORECOMMENTSet = false
var OrderData_STORECOMMENTFailed = false
proc STORECOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_STORECOMMENTSet:
        OrderData_STORECOMMENTSet = true
        try:
            OrderData_STORECOMMENTValue = "ORDER_STORE_COMMENT"
        except JException:
            OrderData_STORECOMMENTFailed = true
            raise
    elif OrderData_STORECOMMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderData")
    OrderData_STORECOMMENTValue

var OrderData_STORECANCELCOMMENTValue: string
var OrderData_STORECANCELCOMMENTSet = false
var OrderData_STORECANCELCOMMENTFailed = false
proc STORECANCELCOMMENT*(t: typedesc[OrderData]): string =
    if not OrderData_STORECANCELCOMMENTSet:
        OrderData_STORECANCELCOMMENTSet = true
        try:
            OrderData_STORECANCELCOMMENTValue = "ORDER_STORE_CANCEL_COMMENT"
        except JException:
            OrderData_STORECANCELCOMMENTFailed = true
            raise
    elif OrderData_STORECANCELCOMMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderData")
    OrderData_STORECANCELCOMMENTValue



proc initOrderData*(this: OrderData) =
    discard

proc newOrderData*(): OrderData =
    result = jnewNamed(OrderData(), "org.allbinary.business.user.commerce.inventory.order.OrderData")
    initOrderData(result)

