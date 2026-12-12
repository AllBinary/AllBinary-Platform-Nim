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
# package org.allbinary.business.user.commerce.inventory.item.option

{.warning[UnusedImport]: off.}
import allbinary_java

type
    XmlOptionItemData* = ref object of JObject

proc newXmlOptionItemData*(): XmlOptionItemData

var XmlOptionItemData_XML_FILE_STATUSValue: string
var XmlOptionItemData_XML_FILE_STATUSSet = false
var XmlOptionItemData_XML_FILE_STATUSFailed = false
proc XML_FILE_STATUS*(t: typedesc[XmlOptionItemData]): string =
    if not XmlOptionItemData_XML_FILE_STATUSSet:
        XmlOptionItemData_XML_FILE_STATUSSet = true
        try:
            XmlOptionItemData_XML_FILE_STATUSValue = "XMLOPTIONITEM_XML_FILE_STATUS"
        except JException:
            XmlOptionItemData_XML_FILE_STATUSFailed = true
            raise
    elif XmlOptionItemData_XML_FILE_STATUSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlOptionItemData")
    XmlOptionItemData_XML_FILE_STATUSValue

var XmlOptionItemData_OPTION_XML_FILEValue: string
var XmlOptionItemData_OPTION_XML_FILESet = false
var XmlOptionItemData_OPTION_XML_FILEFailed = false
proc OPTION_XML_FILE*(t: typedesc[XmlOptionItemData]): string =
    if not XmlOptionItemData_OPTION_XML_FILESet:
        XmlOptionItemData_OPTION_XML_FILESet = true
        try:
            XmlOptionItemData_OPTION_XML_FILEValue = "XMLOPTIONITEM_OPTION_XML_FILE"
        except JException:
            XmlOptionItemData_OPTION_XML_FILEFailed = true
            raise
    elif XmlOptionItemData_OPTION_XML_FILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlOptionItemData")
    XmlOptionItemData_OPTION_XML_FILEValue



proc initXmlOptionItemData*(this: XmlOptionItemData) =
    discard

proc newXmlOptionItemData*(): XmlOptionItemData =
    result = jnewNamed(XmlOptionItemData(), "org.allbinary.business.user.commerce.inventory.item.option.XmlOptionItemData")
    initXmlOptionItemData(result)

