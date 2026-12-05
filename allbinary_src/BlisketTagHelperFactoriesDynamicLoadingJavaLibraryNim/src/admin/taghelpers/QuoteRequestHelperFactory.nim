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
    QuoteRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newQuoteRequestHelperFactory*(): QuoteRequestHelperFactory
proc initQuoteRequestHelperFactory*(this: QuoteRequestHelperFactory)
method getInstance*(this: QuoteRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var QuoteRequestHelperFactory_CLASSNAMEValue: string
var QuoteRequestHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[QuoteRequestHelperFactory]): string =
    if not QuoteRequestHelperFactory_CLASSNAMESet:
        QuoteRequestHelperFactory_CLASSNAMESet = true
        QuoteRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.QuoteRequestHelper"
    QuoteRequestHelperFactory_CLASSNAMEValue

var QuoteRequestHelperFactory_FACTORYNAMEValue: string
var QuoteRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[QuoteRequestHelperFactory]): string =
    if not QuoteRequestHelperFactory_FACTORYNAMESet:
        QuoteRequestHelperFactory_FACTORYNAMESet = true
        QuoteRequestHelperFactory_FACTORYNAMEValue = "QuodeRequestHelperFactory"
    QuoteRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initQuoteRequestHelperFactory*(this: QuoteRequestHelperFactory) =
        discard
        discard

proc newQuoteRequestHelperFactory*(): QuoteRequestHelperFactory =
    result = QuoteRequestHelperFactory()
    initQuoteRequestHelperFactory(result)

method getInstance*(this: QuoteRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(QuoteRequestHelperFactory.FACTORYNAME, QuoteRequestHelperFactory.CLASSNAME, hashMap, pageContext)

