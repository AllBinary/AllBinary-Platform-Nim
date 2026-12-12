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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    XmlOptionItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newXmlOptionItemsRequestHelperFactory*(): XmlOptionItemsRequestHelperFactory
proc initXmlOptionItemsRequestHelperFactory*(this: XmlOptionItemsRequestHelperFactory)
method getInstance*(this: XmlOptionItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var XmlOptionItemsRequestHelperFactory_CLASSNAMEValue: string
var XmlOptionItemsRequestHelperFactory_CLASSNAMESet = false
var XmlOptionItemsRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[XmlOptionItemsRequestHelperFactory]): string =
    if not XmlOptionItemsRequestHelperFactory_CLASSNAMESet:
        XmlOptionItemsRequestHelperFactory_CLASSNAMESet = true
        try:
            XmlOptionItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.XmlOptionItemsRequestHelper"
        except JException:
            XmlOptionItemsRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif XmlOptionItemsRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlOptionItemsRequestHelperFactory")
    XmlOptionItemsRequestHelperFactory_CLASSNAMEValue

var XmlOptionItemsRequestHelperFactory_FACTORYNAMEValue: string
var XmlOptionItemsRequestHelperFactory_FACTORYNAMESet = false
var XmlOptionItemsRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[XmlOptionItemsRequestHelperFactory]): string =
    if not XmlOptionItemsRequestHelperFactory_FACTORYNAMESet:
        XmlOptionItemsRequestHelperFactory_FACTORYNAMESet = true
        try:
            XmlOptionItemsRequestHelperFactory_FACTORYNAMEValue = "XmlOptionHelperFactory"
        except JException:
            XmlOptionItemsRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif XmlOptionItemsRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlOptionItemsRequestHelperFactory")
    XmlOptionItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initXmlOptionItemsRequestHelperFactory*(this: XmlOptionItemsRequestHelperFactory) =
        discard
        discard

proc newXmlOptionItemsRequestHelperFactory*(): XmlOptionItemsRequestHelperFactory =
    result = jnewNamed(XmlOptionItemsRequestHelperFactory(), "admin.taghelpers.XmlOptionItemsRequestHelperFactory")
    initXmlOptionItemsRequestHelperFactory(result)

method getInstance*(this: XmlOptionItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(XmlOptionItemsRequestHelperFactory.FACTORYNAME, XmlOptionItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

