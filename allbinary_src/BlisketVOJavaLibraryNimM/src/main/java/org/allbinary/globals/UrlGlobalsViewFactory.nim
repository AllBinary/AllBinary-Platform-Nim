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
# package org.allbinary.globals

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule

type
    UrlGlobalsViewFactory* = ref object of JObject

proc newUrlGlobalsViewFactory*(): UrlGlobalsViewFactory
proc initUrlGlobalsViewFactory*(this: UrlGlobalsViewFactory)
proc getInstance*(t: typedesc[UrlGlobalsViewFactory]): DomNodeInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/globals/UrlGlobalsView as UrlGlobalsViewModule
export UrlGlobalsViewModule


proc initUrlGlobalsViewFactory*(this: UrlGlobalsViewFactory) =
        discard
        discard

proc newUrlGlobalsViewFactory*(): UrlGlobalsViewFactory =
    result = jnewNamed(UrlGlobalsViewFactory(), "org.allbinary.globals.UrlGlobalsViewFactory")
    initUrlGlobalsViewFactory(result)

proc getInstance*(t: typedesc[UrlGlobalsViewFactory]): DomNodeInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return DomNodeInterface(JObject(newUrlGlobalsView()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "GlobalsViewFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckUrlGlobalsViewFactory() {.used.} =
        discard UrlGlobalsViewFactory.getInstance()


