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
var OrderHistoryData_MAXIDLENFailed = false
proc MAXIDLEN*(t: typedesc[OrderHistoryData]): int32 =
    if not OrderHistoryData_MAXIDLENSet:
        OrderHistoryData_MAXIDLENSet = true
        try:
            OrderHistoryData_MAXIDLENValue = 19
        except JException:
            OrderHistoryData_MAXIDLENFailed = true
            raise
    elif OrderHistoryData_MAXIDLENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_MAXIDLENValue
proc `MAXIDLEN=`*(t: typedesc[OrderHistoryData], value: int32) =
    OrderHistoryData_MAXIDLENSet = true
    OrderHistoryData_MAXIDLENValue = value

var OrderHistoryData_DATEDELTAValue: string
var OrderHistoryData_DATEDELTASet = false
var OrderHistoryData_DATEDELTAFailed = false
proc DATEDELTA*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_DATEDELTASet:
        OrderHistoryData_DATEDELTASet = true
        try:
            OrderHistoryData_DATEDELTAValue = "DATE_DELTA"
        except JException:
            OrderHistoryData_DATEDELTAFailed = true
            raise
    elif OrderHistoryData_DATEDELTAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_DATEDELTAValue

var OrderHistoryData_DATETYPEValue: string
var OrderHistoryData_DATETYPESet = false
var OrderHistoryData_DATETYPEFailed = false
proc DATETYPE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_DATETYPESet:
        OrderHistoryData_DATETYPESet = true
        try:
            OrderHistoryData_DATETYPEValue = "DATE_TYPE"
        except JException:
            OrderHistoryData_DATETYPEFailed = true
            raise
    elif OrderHistoryData_DATETYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_DATETYPEValue

var OrderHistoryData_TYPELONGValue: string
var OrderHistoryData_TYPELONGSet = false
var OrderHistoryData_TYPELONGFailed = false
proc TYPELONG*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TYPELONGSet:
        OrderHistoryData_TYPELONGSet = true
        try:
            OrderHistoryData_TYPELONGValue = "TYPE_LONG"
        except JException:
            OrderHistoryData_TYPELONGFailed = true
            raise
    elif OrderHistoryData_TYPELONGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TYPELONGValue

var OrderHistoryData_TYPECAESARValue: string
var OrderHistoryData_TYPECAESARSet = false
var OrderHistoryData_TYPECAESARFailed = false
proc TYPECAESAR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TYPECAESARSet:
        OrderHistoryData_TYPECAESARSet = true
        try:
            OrderHistoryData_TYPECAESARValue = "TYPE_CAESAR"
        except JException:
            OrderHistoryData_TYPECAESARFailed = true
            raise
    elif OrderHistoryData_TYPECAESARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TYPECAESARValue

var OrderHistoryData_TODATEValue: string
var OrderHistoryData_TODATESet = false
var OrderHistoryData_TODATEFailed = false
proc TODATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TODATESet:
        OrderHistoryData_TODATESet = true
        try:
            OrderHistoryData_TODATEValue = "TO_DATE"
        except JException:
            OrderHistoryData_TODATEFailed = true
            raise
    elif OrderHistoryData_TODATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TODATEValue

var OrderHistoryData_FROMHOURValue: string
var OrderHistoryData_FROMHOURSet = false
var OrderHistoryData_FROMHOURFailed = false
proc FROMHOUR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMHOURSet:
        OrderHistoryData_FROMHOURSet = true
        try:
            OrderHistoryData_FROMHOURValue = "FROM_HOUR"
        except JException:
            OrderHistoryData_FROMHOURFailed = true
            raise
    elif OrderHistoryData_FROMHOURFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_FROMHOURValue

var OrderHistoryData_FROMDAYValue: string
var OrderHistoryData_FROMDAYSet = false
var OrderHistoryData_FROMDAYFailed = false
proc FROMDAY*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMDAYSet:
        OrderHistoryData_FROMDAYSet = true
        try:
            OrderHistoryData_FROMDAYValue = "FROM_DAY"
        except JException:
            OrderHistoryData_FROMDAYFailed = true
            raise
    elif OrderHistoryData_FROMDAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_FROMDAYValue

var OrderHistoryData_FROMMONTHValue: string
var OrderHistoryData_FROMMONTHSet = false
var OrderHistoryData_FROMMONTHFailed = false
proc FROMMONTH*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMMONTHSet:
        OrderHistoryData_FROMMONTHSet = true
        try:
            OrderHistoryData_FROMMONTHValue = "FROM_MONTH"
        except JException:
            OrderHistoryData_FROMMONTHFailed = true
            raise
    elif OrderHistoryData_FROMMONTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_FROMMONTHValue

var OrderHistoryData_FROMYEARValue: string
var OrderHistoryData_FROMYEARSet = false
var OrderHistoryData_FROMYEARFailed = false
proc FROMYEAR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_FROMYEARSet:
        OrderHistoryData_FROMYEARSet = true
        try:
            OrderHistoryData_FROMYEARValue = "FROM_YEAR"
        except JException:
            OrderHistoryData_FROMYEARFailed = true
            raise
    elif OrderHistoryData_FROMYEARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_FROMYEARValue

var OrderHistoryData_TOHOURValue: string
var OrderHistoryData_TOHOURSet = false
var OrderHistoryData_TOHOURFailed = false
proc TOHOUR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOHOURSet:
        OrderHistoryData_TOHOURSet = true
        try:
            OrderHistoryData_TOHOURValue = "TO_HOUR"
        except JException:
            OrderHistoryData_TOHOURFailed = true
            raise
    elif OrderHistoryData_TOHOURFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TOHOURValue

var OrderHistoryData_TODAYValue: string
var OrderHistoryData_TODAYSet = false
var OrderHistoryData_TODAYFailed = false
proc TODAY*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TODAYSet:
        OrderHistoryData_TODAYSet = true
        try:
            OrderHistoryData_TODAYValue = "TO_DAY"
        except JException:
            OrderHistoryData_TODAYFailed = true
            raise
    elif OrderHistoryData_TODAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TODAYValue

var OrderHistoryData_TOMONTHValue: string
var OrderHistoryData_TOMONTHSet = false
var OrderHistoryData_TOMONTHFailed = false
proc TOMONTH*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOMONTHSet:
        OrderHistoryData_TOMONTHSet = true
        try:
            OrderHistoryData_TOMONTHValue = "TO_MONTH"
        except JException:
            OrderHistoryData_TOMONTHFailed = true
            raise
    elif OrderHistoryData_TOMONTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TOMONTHValue

var OrderHistoryData_TOYEARValue: string
var OrderHistoryData_TOYEARSet = false
var OrderHistoryData_TOYEARFailed = false
proc TOYEAR*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOYEARSet:
        OrderHistoryData_TOYEARSet = true
        try:
            OrderHistoryData_TOYEARValue = "TO_YEAR"
        except JException:
            OrderHistoryData_TOYEARFailed = true
            raise
    elif OrderHistoryData_TOYEARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TOYEARValue

var OrderHistoryData_ORDERHISTORYValue: string
var OrderHistoryData_ORDERHISTORYSet = false
var OrderHistoryData_ORDERHISTORYFailed = false
proc ORDERHISTORY*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_ORDERHISTORYSet:
        OrderHistoryData_ORDERHISTORYSet = true
        try:
            OrderHistoryData_ORDERHISTORYValue = "ORDERHISTORY"
        except JException:
            OrderHistoryData_ORDERHISTORYFailed = true
            raise
    elif OrderHistoryData_ORDERHISTORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_ORDERHISTORYValue

var OrderHistoryData_SHIPPEDDATEValue: string
var OrderHistoryData_SHIPPEDDATESet = false
var OrderHistoryData_SHIPPEDDATEFailed = false
proc SHIPPEDDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDDATESet:
        OrderHistoryData_SHIPPEDDATESet = true
        try:
            OrderHistoryData_SHIPPEDDATEValue = "ORDERHISTORY_SHIPPED_DATE"
        except JException:
            OrderHistoryData_SHIPPEDDATEFailed = true
            raise
    elif OrderHistoryData_SHIPPEDDATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_SHIPPEDDATEValue

var OrderHistoryData_ORDERDATEValue: string
var OrderHistoryData_ORDERDATESet = false
var OrderHistoryData_ORDERDATEFailed = false
proc ORDERDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_ORDERDATESet:
        OrderHistoryData_ORDERDATESet = true
        try:
            OrderHistoryData_ORDERDATEValue = "ORDERHISTORY_ORDER_DATE"
        except JException:
            OrderHistoryData_ORDERDATEFailed = true
            raise
    elif OrderHistoryData_ORDERDATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_ORDERDATEValue

var OrderHistoryData_TRANSDATEValue: string
var OrderHistoryData_TRANSDATESet = false
var OrderHistoryData_TRANSDATEFailed = false
proc TRANSDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TRANSDATESet:
        OrderHistoryData_TRANSDATESet = true
        try:
            OrderHistoryData_TRANSDATEValue = "ORDERHISTORY_TRANS_DATE"
        except JException:
            OrderHistoryData_TRANSDATEFailed = true
            raise
    elif OrderHistoryData_TRANSDATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TRANSDATEValue

var OrderHistoryData_CANCELDATEValue: string
var OrderHistoryData_CANCELDATESet = false
var OrderHistoryData_CANCELDATEFailed = false
proc CANCELDATE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELDATESet:
        OrderHistoryData_CANCELDATESet = true
        try:
            OrderHistoryData_CANCELDATEValue = "ORDERHISTORY_CANCEL_DATE"
        except JException:
            OrderHistoryData_CANCELDATEFailed = true
            raise
    elif OrderHistoryData_CANCELDATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_CANCELDATEValue

var OrderHistoryData_SHIPPEDDATEFORMATTEDValue: string
var OrderHistoryData_SHIPPEDDATEFORMATTEDSet = false
var OrderHistoryData_SHIPPEDDATEFORMATTEDFailed = false
proc SHIPPEDDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDDATEFORMATTEDSet:
        OrderHistoryData_SHIPPEDDATEFORMATTEDSet = true
        try:
            OrderHistoryData_SHIPPEDDATEFORMATTEDValue = "ORDERHISTORY_SHIPPED_DATE_FORMATTED"
        except JException:
            OrderHistoryData_SHIPPEDDATEFORMATTEDFailed = true
            raise
    elif OrderHistoryData_SHIPPEDDATEFORMATTEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_SHIPPEDDATEFORMATTEDValue

var OrderHistoryData_ORDERDATEFORMATTEDValue: string
var OrderHistoryData_ORDERDATEFORMATTEDSet = false
var OrderHistoryData_ORDERDATEFORMATTEDFailed = false
proc ORDERDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_ORDERDATEFORMATTEDSet:
        OrderHistoryData_ORDERDATEFORMATTEDSet = true
        try:
            OrderHistoryData_ORDERDATEFORMATTEDValue = "ORDERHISTORY_ORDER_DATE_FORMATTED"
        except JException:
            OrderHistoryData_ORDERDATEFORMATTEDFailed = true
            raise
    elif OrderHistoryData_ORDERDATEFORMATTEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_ORDERDATEFORMATTEDValue

var OrderHistoryData_TRANSDATEFORMATTEDValue: string
var OrderHistoryData_TRANSDATEFORMATTEDSet = false
var OrderHistoryData_TRANSDATEFORMATTEDFailed = false
proc TRANSDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TRANSDATEFORMATTEDSet:
        OrderHistoryData_TRANSDATEFORMATTEDSet = true
        try:
            OrderHistoryData_TRANSDATEFORMATTEDValue = "ORDERHISTORY_TRANS_DATE_FORMATTED"
        except JException:
            OrderHistoryData_TRANSDATEFORMATTEDFailed = true
            raise
    elif OrderHistoryData_TRANSDATEFORMATTEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TRANSDATEFORMATTEDValue

var OrderHistoryData_CANCELDATEFORMATTEDValue: string
var OrderHistoryData_CANCELDATEFORMATTEDSet = false
var OrderHistoryData_CANCELDATEFORMATTEDFailed = false
proc CANCELDATEFORMATTED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELDATEFORMATTEDSet:
        OrderHistoryData_CANCELDATEFORMATTEDSet = true
        try:
            OrderHistoryData_CANCELDATEFORMATTEDValue = "ORDERHISTORY_CANCEL_DATE_FORMATTED"
        except JException:
            OrderHistoryData_CANCELDATEFORMATTEDFailed = true
            raise
    elif OrderHistoryData_CANCELDATEFORMATTEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_CANCELDATEFORMATTEDValue

var OrderHistoryData_SUBTOTALValue: string
var OrderHistoryData_SUBTOTALSet = false
var OrderHistoryData_SUBTOTALFailed = false
proc SUBTOTAL*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SUBTOTALSet:
        OrderHistoryData_SUBTOTALSet = true
        try:
            OrderHistoryData_SUBTOTALValue = "ORDERHISTORY_SUB_TOTAL"
        except JException:
            OrderHistoryData_SUBTOTALFailed = true
            raise
    elif OrderHistoryData_SUBTOTALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_SUBTOTALValue

var OrderHistoryData_SHIPPINGCOSTValue: string
var OrderHistoryData_SHIPPINGCOSTSet = false
var OrderHistoryData_SHIPPINGCOSTFailed = false
proc SHIPPINGCOST*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPINGCOSTSet:
        OrderHistoryData_SHIPPINGCOSTSet = true
        try:
            OrderHistoryData_SHIPPINGCOSTValue = "ORDERHISTORY_SHIPPING_COST"
        except JException:
            OrderHistoryData_SHIPPINGCOSTFailed = true
            raise
    elif OrderHistoryData_SHIPPINGCOSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_SHIPPINGCOSTValue

var OrderHistoryData_TAXValue: string
var OrderHistoryData_TAXSet = false
var OrderHistoryData_TAXFailed = false
proc TAX*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TAXSet:
        OrderHistoryData_TAXSet = true
        try:
            OrderHistoryData_TAXValue = "ORDERHISTORY_TAX"
        except JException:
            OrderHistoryData_TAXFailed = true
            raise
    elif OrderHistoryData_TAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TAXValue

var OrderHistoryData_TOTALValue: string
var OrderHistoryData_TOTALSet = false
var OrderHistoryData_TOTALFailed = false
proc TOTAL*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_TOTALSet:
        OrderHistoryData_TOTALSet = true
        try:
            OrderHistoryData_TOTALValue = "ORDERHISTORY_TOTAL"
        except JException:
            OrderHistoryData_TOTALFailed = true
            raise
    elif OrderHistoryData_TOTALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_TOTALValue

var OrderHistoryData_CANCELINFOValue: string
var OrderHistoryData_CANCELINFOSet = false
var OrderHistoryData_CANCELINFOFailed = false
proc CANCELINFO*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELINFOSet:
        OrderHistoryData_CANCELINFOSet = true
        try:
            OrderHistoryData_CANCELINFOValue = "ORDERHISTORY_CANCEL_INFO"
        except JException:
            OrderHistoryData_CANCELINFOFailed = true
            raise
    elif OrderHistoryData_CANCELINFOFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_CANCELINFOValue

var OrderHistoryData_CANCELTYPEValue: string
var OrderHistoryData_CANCELTYPESet = false
var OrderHistoryData_CANCELTYPEFailed = false
proc CANCELTYPE*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELTYPESet:
        OrderHistoryData_CANCELTYPESet = true
        try:
            OrderHistoryData_CANCELTYPEValue = "ORDERHISTORY_CANCEL_TYPE"
        except JException:
            OrderHistoryData_CANCELTYPEFailed = true
            raise
    elif OrderHistoryData_CANCELTYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_CANCELTYPEValue

var OrderHistoryData_STATUSValue: string
var OrderHistoryData_STATUSSet = false
var OrderHistoryData_STATUSFailed = false
proc STATUS*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_STATUSSet:
        OrderHistoryData_STATUSSet = true
        try:
            OrderHistoryData_STATUSValue = "ORDERHISTORY_STATUS"
        except JException:
            OrderHistoryData_STATUSFailed = true
            raise
    elif OrderHistoryData_STATUSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_STATUSValue

var OrderHistoryData_PREPROCESSINGNAMEValue: string
var OrderHistoryData_PREPROCESSINGNAMESet = false
var OrderHistoryData_PREPROCESSINGNAMEFailed = false
proc PREPROCESSINGNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PREPROCESSINGNAMESet:
        OrderHistoryData_PREPROCESSINGNAMESet = true
        try:
            OrderHistoryData_PREPROCESSINGNAMEValue = "PREPROCESSING"
        except JException:
            OrderHistoryData_PREPROCESSINGNAMEFailed = true
            raise
    elif OrderHistoryData_PREPROCESSINGNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_PREPROCESSINGNAMEValue

var OrderHistoryData_PROCESSINGNAMEValue: string
var OrderHistoryData_PROCESSINGNAMESet = false
var OrderHistoryData_PROCESSINGNAMEFailed = false
proc PROCESSINGNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PROCESSINGNAMESet:
        OrderHistoryData_PROCESSINGNAMESet = true
        try:
            OrderHistoryData_PROCESSINGNAMEValue = "PROCESSING"
        except JException:
            OrderHistoryData_PROCESSINGNAMEFailed = true
            raise
    elif OrderHistoryData_PROCESSINGNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_PROCESSINGNAMEValue

var OrderHistoryData_CANCELLEDNAMEValue: string
var OrderHistoryData_CANCELLEDNAMESet = false
var OrderHistoryData_CANCELLEDNAMEFailed = false
proc CANCELLEDNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELLEDNAMESet:
        OrderHistoryData_CANCELLEDNAMESet = true
        try:
            OrderHistoryData_CANCELLEDNAMEValue = "CANCELLED"
        except JException:
            OrderHistoryData_CANCELLEDNAMEFailed = true
            raise
    elif OrderHistoryData_CANCELLEDNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_CANCELLEDNAMEValue

var OrderHistoryData_PARTIALLYSHIPPEDNAMEValue: string
var OrderHistoryData_PARTIALLYSHIPPEDNAMESet = false
var OrderHistoryData_PARTIALLYSHIPPEDNAMEFailed = false
proc PARTIALLYSHIPPEDNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PARTIALLYSHIPPEDNAMESet:
        OrderHistoryData_PARTIALLYSHIPPEDNAMESet = true
        try:
            OrderHistoryData_PARTIALLYSHIPPEDNAMEValue = "PARTIALLYSHIPPED"
        except JException:
            OrderHistoryData_PARTIALLYSHIPPEDNAMEFailed = true
            raise
    elif OrderHistoryData_PARTIALLYSHIPPEDNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_PARTIALLYSHIPPEDNAMEValue

var OrderHistoryData_SHIPPEDNAMEValue: string
var OrderHistoryData_SHIPPEDNAMESet = false
var OrderHistoryData_SHIPPEDNAMEFailed = false
proc SHIPPEDNAME*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDNAMESet:
        OrderHistoryData_SHIPPEDNAMESet = true
        try:
            OrderHistoryData_SHIPPEDNAMEValue = "SHIPPED"
        except JException:
            OrderHistoryData_SHIPPEDNAMEFailed = true
            raise
    elif OrderHistoryData_SHIPPEDNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_SHIPPEDNAMEValue

var OrderHistoryData_PREPROCESSINGValue: string
var OrderHistoryData_PREPROCESSINGSet = false
var OrderHistoryData_PREPROCESSINGFailed = false
proc PREPROCESSING*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PREPROCESSINGSet:
        OrderHistoryData_PREPROCESSINGSet = true
        try:
            OrderHistoryData_PREPROCESSINGValue = "Order Preprocessing"
        except JException:
            OrderHistoryData_PREPROCESSINGFailed = true
            raise
    elif OrderHistoryData_PREPROCESSINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_PREPROCESSINGValue

var OrderHistoryData_PROCESSINGValue: string
var OrderHistoryData_PROCESSINGSet = false
var OrderHistoryData_PROCESSINGFailed = false
proc PROCESSING*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PROCESSINGSet:
        OrderHistoryData_PROCESSINGSet = true
        try:
            OrderHistoryData_PROCESSINGValue = "Order Processing"
        except JException:
            OrderHistoryData_PROCESSINGFailed = true
            raise
    elif OrderHistoryData_PROCESSINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_PROCESSINGValue

var OrderHistoryData_CANCELLEDValue: string
var OrderHistoryData_CANCELLEDSet = false
var OrderHistoryData_CANCELLEDFailed = false
proc CANCELLED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_CANCELLEDSet:
        OrderHistoryData_CANCELLEDSet = true
        try:
            OrderHistoryData_CANCELLEDValue = "Order Cancelled"
        except JException:
            OrderHistoryData_CANCELLEDFailed = true
            raise
    elif OrderHistoryData_CANCELLEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_CANCELLEDValue

var OrderHistoryData_PARTIALLYSHIPPEDValue: string
var OrderHistoryData_PARTIALLYSHIPPEDSet = false
var OrderHistoryData_PARTIALLYSHIPPEDFailed = false
proc PARTIALLYSHIPPED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_PARTIALLYSHIPPEDSet:
        OrderHistoryData_PARTIALLYSHIPPEDSet = true
        try:
            OrderHistoryData_PARTIALLYSHIPPEDValue = "Order Partially Shipped"
        except JException:
            OrderHistoryData_PARTIALLYSHIPPEDFailed = true
            raise
    elif OrderHistoryData_PARTIALLYSHIPPEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_PARTIALLYSHIPPEDValue

var OrderHistoryData_SHIPPEDValue: string
var OrderHistoryData_SHIPPEDSet = false
var OrderHistoryData_SHIPPEDFailed = false
proc SHIPPED*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SHIPPEDSet:
        OrderHistoryData_SHIPPEDSet = true
        try:
            OrderHistoryData_SHIPPEDValue = "Order Shipped"
        except JException:
            OrderHistoryData_SHIPPEDFailed = true
            raise
    elif OrderHistoryData_SHIPPEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_SHIPPEDValue

var OrderHistoryData_SETSTATUSValue: string
var OrderHistoryData_SETSTATUSSet = false
var OrderHistoryData_SETSTATUSFailed = false
proc SETSTATUS*(t: typedesc[OrderHistoryData]): string =
    if not OrderHistoryData_SETSTATUSSet:
        OrderHistoryData_SETSTATUSSet = true
        try:
            OrderHistoryData_SETSTATUSValue = "Set Status"
        except JException:
            OrderHistoryData_SETSTATUSFailed = true
            raise
    elif OrderHistoryData_SETSTATUSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryData")
    OrderHistoryData_SETSTATUSValue



proc initOrderHistoryData*(this: OrderHistoryData) =
    discard

proc newOrderHistoryData*(): OrderHistoryData =
    result = jnewNamed(OrderHistoryData(), "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData")
    initOrderHistoryData(result)

