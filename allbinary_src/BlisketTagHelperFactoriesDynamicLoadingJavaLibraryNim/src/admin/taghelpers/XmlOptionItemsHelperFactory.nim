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
    XmlOptionItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newXmlOptionItemsHelperFactory*(): XmlOptionItemsHelperFactory
proc initXmlOptionItemsHelperFactory*(this: XmlOptionItemsHelperFactory)
method getInstance*(this: XmlOptionItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var XmlOptionItemsHelperFactory_CLASSNAMEValue: string
var XmlOptionItemsHelperFactory_CLASSNAMESet = false
var XmlOptionItemsHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[XmlOptionItemsHelperFactory]): string =
    if not XmlOptionItemsHelperFactory_CLASSNAMESet:
        XmlOptionItemsHelperFactory_CLASSNAMESet = true
        try:
            XmlOptionItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.XmlOptionItemsHelper"
        except JException:
            XmlOptionItemsHelperFactory_CLASSNAMEFailed = true
            raise
    elif XmlOptionItemsHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlOptionItemsHelperFactory")
    XmlOptionItemsHelperFactory_CLASSNAMEValue

var XmlOptionItemsHelperFactory_FACTORYNAMEValue: string
var XmlOptionItemsHelperFactory_FACTORYNAMESet = false
var XmlOptionItemsHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[XmlOptionItemsHelperFactory]): string =
    if not XmlOptionItemsHelperFactory_FACTORYNAMESet:
        XmlOptionItemsHelperFactory_FACTORYNAMESet = true
        try:
            XmlOptionItemsHelperFactory_FACTORYNAMEValue = "XmlOptionHelperFactory"
        except JException:
            XmlOptionItemsHelperFactory_FACTORYNAMEFailed = true
            raise
    elif XmlOptionItemsHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlOptionItemsHelperFactory")
    XmlOptionItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initXmlOptionItemsHelperFactory*(this: XmlOptionItemsHelperFactory) =
        discard
        discard

proc newXmlOptionItemsHelperFactory*(): XmlOptionItemsHelperFactory =
    result = jnewNamed(XmlOptionItemsHelperFactory(), "admin.taghelpers.XmlOptionItemsHelperFactory")
    initXmlOptionItemsHelperFactory(result)

method getInstance*(this: XmlOptionItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(XmlOptionItemsHelperFactory.FACTORYNAME, XmlOptionItemsHelperFactory.CLASSNAME, hashMap, pageContext)

