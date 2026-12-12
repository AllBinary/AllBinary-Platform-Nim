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
    QuoteHelperFactory* = ref object of TagHelperFactoryInterface

proc newQuoteHelperFactory*(): QuoteHelperFactory
proc initQuoteHelperFactory*(this: QuoteHelperFactory)
method getInstance*(this: QuoteHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var QuoteHelperFactory_CLASSNAMEValue: string
var QuoteHelperFactory_CLASSNAMESet = false
var QuoteHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[QuoteHelperFactory]): string =
    if not QuoteHelperFactory_CLASSNAMESet:
        QuoteHelperFactory_CLASSNAMESet = true
        try:
            QuoteHelperFactory_CLASSNAMEValue = "admin.taghelpers.QuoteHelper"
        except JException:
            QuoteHelperFactory_CLASSNAMEFailed = true
            raise
    elif QuoteHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class QuoteHelperFactory")
    QuoteHelperFactory_CLASSNAMEValue

var QuoteHelperFactory_FACTORYNAMEValue: string
var QuoteHelperFactory_FACTORYNAMESet = false
var QuoteHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[QuoteHelperFactory]): string =
    if not QuoteHelperFactory_FACTORYNAMESet:
        QuoteHelperFactory_FACTORYNAMESet = true
        try:
            QuoteHelperFactory_FACTORYNAMEValue = "QuoteHelperFactory"
        except JException:
            QuoteHelperFactory_FACTORYNAMEFailed = true
            raise
    elif QuoteHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class QuoteHelperFactory")
    QuoteHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initQuoteHelperFactory*(this: QuoteHelperFactory) =
        discard
        discard

proc newQuoteHelperFactory*(): QuoteHelperFactory =
    result = jnewNamed(QuoteHelperFactory(), "admin.taghelpers.QuoteHelperFactory")
    initQuoteHelperFactory(result)

method getInstance*(this: QuoteHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(QuoteHelperFactory.FACTORYNAME, QuoteHelperFactory.CLASSNAME, hashMap, pageContext)

