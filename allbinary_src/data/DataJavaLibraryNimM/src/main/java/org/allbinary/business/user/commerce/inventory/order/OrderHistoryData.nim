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
    OrderHistoryData* = ref object of JObject

proc newOrderHistoryData*(): OrderHistoryData

var OrderHistoryData_MAXIDLENValue: int32
var OrderHistoryData_MAXIDLENSet = false
proc MAXIDLEN*(t: typedesc[OrderHistoryData]): int32 =
    if not OrderHistoryData_MAXIDLENSet:
        OrderHistoryData_MAXIDLENSet = true
        OrderHistoryData_MAXIDLENValue = 19
    OrderHistoryData_MAXIDLENValue
proc `MAXIDLEN=`*(t: typedesc[OrderHistoryData], value: int32) =
    OrderHistoryData_MAXIDLENSet = true
    OrderHistoryData_MAXIDLENValue = value

var OrderHistoryData_DATEDELTAValue: string
var OrderHistoryData_DATEDELTASet = false
proc DATEDELTA*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_DATEDELTASet:
        OrderHistoryData_DATEDELTASet = true
        OrderHistoryData_DATEDELTAValue = "DATE_DELTA"
    OrderHistoryData_DATEDELTAValue

var OrderHistoryData_DATETYPEValue: string
var OrderHistoryData_DATETYPESet = false
proc DATETYPE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_DATETYPESet:
        OrderHistoryData_DATETYPESet = true
        OrderHistoryData_DATETYPEValue = "DATE_TYPE"
    OrderHistoryData_DATETYPEValue

var OrderHistoryData_TYPELONGValue: string
var OrderHistoryData_TYPELONGSet = false
proc TYPELONG*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TYPELONGSet:
        OrderHistoryData_TYPELONGSet = true
        OrderHistoryData_TYPELONGValue = "TYPE_LONG"
    OrderHistoryData_TYPELONGValue

var OrderHistoryData_TYPECAESARValue: string
var OrderHistoryData_TYPECAESARSet = false
proc TYPECAESAR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TYPECAESARSet:
        OrderHistoryData_TYPECAESARSet = true
        OrderHistoryData_TYPECAESARValue = "TYPE_CAESAR"
    OrderHistoryData_TYPECAESARValue

var OrderHistoryData_TODATEValue: string
var OrderHistoryData_TODATESet = false
proc TODATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TODATESet:
        OrderHistoryData_TODATESet = true
        OrderHistoryData_TODATEValue = "TO_DATE"
    OrderHistoryData_TODATEValue

var OrderHistoryData_FROMHOURValue: string
var OrderHistoryData_FROMHOURSet = false
proc FROMHOUR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMHOURSet:
        OrderHistoryData_FROMHOURSet = true
        OrderHistoryData_FROMHOURValue = "FROM_HOUR"
    OrderHistoryData_FROMHOURValue

var OrderHistoryData_FROMDAYValue: string
var OrderHistoryData_FROMDAYSet = false
proc FROMDAY*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMDAYSet:
        OrderHistoryData_FROMDAYSet = true
        OrderHistoryData_FROMDAYValue = "FROM_DAY"
    OrderHistoryData_FROMDAYValue

var OrderHistoryData_FROMMONTHValue: string
var OrderHistoryData_FROMMONTHSet = false
proc FROMMONTH*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMMONTHSet:
        OrderHistoryData_FROMMONTHSet = true
        OrderHistoryData_FROMMONTHValue = "FROM_MONTH"
    OrderHistoryData_FROMMONTHValue

var OrderHistoryData_FROMYEARValue: string
var OrderHistoryData_FROMYEARSet = false
proc FROMYEAR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMYEARSet:
        OrderHistoryData_FROMYEARSet = true
        OrderHistoryData_FROMYEARValue = "FROM_YEAR"
    OrderHistoryData_FROMYEARValue

var OrderHistoryData_TOHOURValue: string
var OrderHistoryData_TOHOURSet = false
proc TOHOUR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOHOURSet:
        OrderHistoryData_TOHOURSet = true
        OrderHistoryData_TOHOURValue = "TO_HOUR"
    OrderHistoryData_TOHOURValue

var OrderHistoryData_TODAYValue: string
var OrderHistoryData_TODAYSet = false
proc TODAY*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TODAYSet:
        OrderHistoryData_TODAYSet = true
        OrderHistoryData_TODAYValue = "TO_DAY"
    OrderHistoryData_TODAYValue

var OrderHistoryData_TOMONTHValue: string
var OrderHistoryData_TOMONTHSet = false
proc TOMONTH*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOMONTHSet:
        OrderHistoryData_TOMONTHSet = true
        OrderHistoryData_TOMONTHValue = "TO_MONTH"
    OrderHistoryData_TOMONTHValue

var OrderHistoryData_TOYEARValue: string
var OrderHistoryData_TOYEARSet = false
proc TOYEAR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOYEARSet:
        OrderHistoryData_TOYEARSet = true
        OrderHistoryData_TOYEARValue = "TO_YEAR"
    OrderHistoryData_TOYEARValue

var OrderHistoryData_ORDERHISTORYValue: string
var OrderHistoryData_ORDERHISTORYSet = false
proc ORDERHISTORY*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_ORDERHISTORYSet:
        OrderHistoryData_ORDERHISTORYSet = true
        OrderHistoryData_ORDERHISTORYValue = "ORDERHISTORY"
    OrderHistoryData_ORDERHISTORYValue

var OrderHistoryData_SHIPPEDDATEValue: string
var OrderHistoryData_SHIPPEDDATESet = false
proc SHIPPEDDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDDATESet:
        OrderHistoryData_SHIPPEDDATESet = true
        OrderHistoryData_SHIPPEDDATEValue = "ORDERHISTORY_SHIPPED_DATE"
    OrderHistoryData_SHIPPEDDATEValue

var OrderHistoryData_ORDERDATEValue: string
var OrderHistoryData_ORDERDATESet = false
proc ORDERDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_ORDERDATESet:
        OrderHistoryData_ORDERDATESet = true
        OrderHistoryData_ORDERDATEValue = "ORDERHISTORY_ORDER_DATE"
    OrderHistoryData_ORDERDATEValue

var OrderHistoryData_TRANSDATEValue: string
var OrderHistoryData_TRANSDATESet = false
proc TRANSDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TRANSDATESet:
        OrderHistoryData_TRANSDATESet = true
        OrderHistoryData_TRANSDATEValue = "ORDERHISTORY_TRANS_DATE"
    OrderHistoryData_TRANSDATEValue

var OrderHistoryData_CANCELDATEValue: string
var OrderHistoryData_CANCELDATESet = false
proc CANCELDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELDATESet:
        OrderHistoryData_CANCELDATESet = true
        OrderHistoryData_CANCELDATEValue = "ORDERHISTORY_CANCEL_DATE"
    OrderHistoryData_CANCELDATEValue

var OrderHistoryData_SHIPPEDDATEFORMATTEDValue: string
var OrderHistoryData_SHIPPEDDATEFORMATTEDSet = false
proc SHIPPEDDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDDATEFORMATTEDSet:
        OrderHistoryData_SHIPPEDDATEFORMATTEDSet = true
        OrderHistoryData_SHIPPEDDATEFORMATTEDValue = "ORDERHISTORY_SHIPPED_DATE_FORMATTED"
    OrderHistoryData_SHIPPEDDATEFORMATTEDValue

var OrderHistoryData_ORDERDATEFORMATTEDValue: string
var OrderHistoryData_ORDERDATEFORMATTEDSet = false
proc ORDERDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_ORDERDATEFORMATTEDSet:
        OrderHistoryData_ORDERDATEFORMATTEDSet = true
        OrderHistoryData_ORDERDATEFORMATTEDValue = "ORDERHISTORY_ORDER_DATE_FORMATTED"
    OrderHistoryData_ORDERDATEFORMATTEDValue

var OrderHistoryData_TRANSDATEFORMATTEDValue: string
var OrderHistoryData_TRANSDATEFORMATTEDSet = false
proc TRANSDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TRANSDATEFORMATTEDSet:
        OrderHistoryData_TRANSDATEFORMATTEDSet = true
        OrderHistoryData_TRANSDATEFORMATTEDValue = "ORDERHISTORY_TRANS_DATE_FORMATTED"
    OrderHistoryData_TRANSDATEFORMATTEDValue

var OrderHistoryData_CANCELDATEFORMATTEDValue: string
var OrderHistoryData_CANCELDATEFORMATTEDSet = false
proc CANCELDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELDATEFORMATTEDSet:
        OrderHistoryData_CANCELDATEFORMATTEDSet = true
        OrderHistoryData_CANCELDATEFORMATTEDValue = "ORDERHISTORY_CANCEL_DATE_FORMATTED"
    OrderHistoryData_CANCELDATEFORMATTEDValue

var OrderHistoryData_SUBTOTALValue: string
var OrderHistoryData_SUBTOTALSet = false
proc SUBTOTAL*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SUBTOTALSet:
        OrderHistoryData_SUBTOTALSet = true
        OrderHistoryData_SUBTOTALValue = "ORDERHISTORY_SUB_TOTAL"
    OrderHistoryData_SUBTOTALValue

var OrderHistoryData_SHIPPINGCOSTValue: string
var OrderHistoryData_SHIPPINGCOSTSet = false
proc SHIPPINGCOST*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPINGCOSTSet:
        OrderHistoryData_SHIPPINGCOSTSet = true
        OrderHistoryData_SHIPPINGCOSTValue = "ORDERHISTORY_SHIPPING_COST"
    OrderHistoryData_SHIPPINGCOSTValue

var OrderHistoryData_TAXValue: string
var OrderHistoryData_TAXSet = false
proc TAX*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TAXSet:
        OrderHistoryData_TAXSet = true
        OrderHistoryData_TAXValue = "ORDERHISTORY_TAX"
    OrderHistoryData_TAXValue

var OrderHistoryData_TOTALValue: string
var OrderHistoryData_TOTALSet = false
proc TOTAL*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOTALSet:
        OrderHistoryData_TOTALSet = true
        OrderHistoryData_TOTALValue = "ORDERHISTORY_TOTAL"
    OrderHistoryData_TOTALValue

var OrderHistoryData_CANCELINFOValue: string
var OrderHistoryData_CANCELINFOSet = false
proc CANCELINFO*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELINFOSet:
        OrderHistoryData_CANCELINFOSet = true
        OrderHistoryData_CANCELINFOValue = "ORDERHISTORY_CANCEL_INFO"
    OrderHistoryData_CANCELINFOValue

var OrderHistoryData_CANCELTYPEValue: string
var OrderHistoryData_CANCELTYPESet = false
proc CANCELTYPE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELTYPESet:
        OrderHistoryData_CANCELTYPESet = true
        OrderHistoryData_CANCELTYPEValue = "ORDERHISTORY_CANCEL_TYPE"
    OrderHistoryData_CANCELTYPEValue

var OrderHistoryData_STATUSValue: string
var OrderHistoryData_STATUSSet = false
proc STATUS*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_STATUSSet:
        OrderHistoryData_STATUSSet = true
        OrderHistoryData_STATUSValue = "ORDERHISTORY_STATUS"
    OrderHistoryData_STATUSValue

var OrderHistoryData_PREPROCESSINGNAMEValue: string
var OrderHistoryData_PREPROCESSINGNAMESet = false
proc PREPROCESSINGNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PREPROCESSINGNAMESet:
        OrderHistoryData_PREPROCESSINGNAMESet = true
        OrderHistoryData_PREPROCESSINGNAMEValue = "PREPROCESSING"
    OrderHistoryData_PREPROCESSINGNAMEValue

var OrderHistoryData_PROCESSINGNAMEValue: string
var OrderHistoryData_PROCESSINGNAMESet = false
proc PROCESSINGNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PROCESSINGNAMESet:
        OrderHistoryData_PROCESSINGNAMESet = true
        OrderHistoryData_PROCESSINGNAMEValue = "PROCESSING"
    OrderHistoryData_PROCESSINGNAMEValue

var OrderHistoryData_CANCELLEDNAMEValue: string
var OrderHistoryData_CANCELLEDNAMESet = false
proc CANCELLEDNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELLEDNAMESet:
        OrderHistoryData_CANCELLEDNAMESet = true
        OrderHistoryData_CANCELLEDNAMEValue = "CANCELLED"
    OrderHistoryData_CANCELLEDNAMEValue

var OrderHistoryData_PARTIALLYSHIPPEDNAMEValue: string
var OrderHistoryData_PARTIALLYSHIPPEDNAMESet = false
proc PARTIALLYSHIPPEDNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PARTIALLYSHIPPEDNAMESet:
        OrderHistoryData_PARTIALLYSHIPPEDNAMESet = true
        OrderHistoryData_PARTIALLYSHIPPEDNAMEValue = "PARTIALLYSHIPPED"
    OrderHistoryData_PARTIALLYSHIPPEDNAMEValue

var OrderHistoryData_SHIPPEDNAMEValue: string
var OrderHistoryData_SHIPPEDNAMESet = false
proc SHIPPEDNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDNAMESet:
        OrderHistoryData_SHIPPEDNAMESet = true
        OrderHistoryData_SHIPPEDNAMEValue = "SHIPPED"
    OrderHistoryData_SHIPPEDNAMEValue

var OrderHistoryData_PREPROCESSINGValue: string
var OrderHistoryData_PREPROCESSINGSet = false
proc PREPROCESSING*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PREPROCESSINGSet:
        OrderHistoryData_PREPROCESSINGSet = true
        OrderHistoryData_PREPROCESSINGValue = "Order Preprocessing"
    OrderHistoryData_PREPROCESSINGValue

var OrderHistoryData_PROCESSINGValue: string
var OrderHistoryData_PROCESSINGSet = false
proc PROCESSING*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PROCESSINGSet:
        OrderHistoryData_PROCESSINGSet = true
        OrderHistoryData_PROCESSINGValue = "Order Processing"
    OrderHistoryData_PROCESSINGValue

var OrderHistoryData_CANCELLEDValue: string
var OrderHistoryData_CANCELLEDSet = false
proc CANCELLED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELLEDSet:
        OrderHistoryData_CANCELLEDSet = true
        OrderHistoryData_CANCELLEDValue = "Order Cancelled"
    OrderHistoryData_CANCELLEDValue

var OrderHistoryData_PARTIALLYSHIPPEDValue: string
var OrderHistoryData_PARTIALLYSHIPPEDSet = false
proc PARTIALLYSHIPPED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PARTIALLYSHIPPEDSet:
        OrderHistoryData_PARTIALLYSHIPPEDSet = true
        OrderHistoryData_PARTIALLYSHIPPEDValue = "Order Partially Shipped"
    OrderHistoryData_PARTIALLYSHIPPEDValue

var OrderHistoryData_SHIPPEDValue: string
var OrderHistoryData_SHIPPEDSet = false
proc SHIPPED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDSet:
        OrderHistoryData_SHIPPEDSet = true
        OrderHistoryData_SHIPPEDValue = "Order Shipped"
    OrderHistoryData_SHIPPEDValue

var OrderHistoryData_SETSTATUSValue: string
var OrderHistoryData_SETSTATUSSet = false
proc SETSTATUS*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SETSTATUSSet:
        OrderHistoryData_SETSTATUSSet = true
        OrderHistoryData_SETSTATUSValue = "Set Status"
    OrderHistoryData_SETSTATUSValue



proc initOrderHistoryData*(this: OrderHistoryData) =
    discard

proc newOrderHistoryData*(): OrderHistoryData =
    result = OrderHistoryData()
    initOrderHistoryData(result)

