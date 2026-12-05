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
proc XML_FILE_STATUS*(t: typedesc[XmlOptionItemData]): string =
    if not XmlOptionItemData_XML_FILE_STATUSSet:
        XmlOptionItemData_XML_FILE_STATUSSet = true
        XmlOptionItemData_XML_FILE_STATUSValue = "XMLOPTIONITEM_XML_FILE_STATUS"
    XmlOptionItemData_XML_FILE_STATUSValue

var XmlOptionItemData_OPTION_XML_FILEValue: string
var XmlOptionItemData_OPTION_XML_FILESet = false
proc OPTION_XML_FILE*(t: typedesc[XmlOptionItemData]): string =
    if not XmlOptionItemData_OPTION_XML_FILESet:
        XmlOptionItemData_OPTION_XML_FILESet = true
        XmlOptionItemData_OPTION_XML_FILEValue = "XMLOPTIONITEM_OPTION_XML_FILE"
    XmlOptionItemData_OPTION_XML_FILEValue



proc initXmlOptionItemData*(this: XmlOptionItemData) =
    discard

proc newXmlOptionItemData*(): XmlOptionItemData =
    result = XmlOptionItemData()
    initXmlOptionItemData(result)

