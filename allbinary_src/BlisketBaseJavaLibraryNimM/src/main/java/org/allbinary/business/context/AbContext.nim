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
# package org.allbinary.business.context

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    AbContext* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        propertiesHashMap*: HashMap
        pageContext*: PageContext

proc newAbContext*(propertiesHashMap: HashMap, pageContext: PageContext): AbContext
proc initAbContext*(this: AbContext, propertiesHashMap: HashMap, pageContext: PageContext)
method getWeblisketSession*(this: AbContext): WeblisketSessionInterface {.base, discardable.}
method getPageContext*(this: AbContext): PageContext {.base, discardable.}
method getPropertiesHashMap*(this: AbContext): HashMap {.base, discardable.}

import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbContext(this: AbContext) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initAbContext*(this: AbContext, propertiesHashMap: HashMap, pageContext: PageContext) =
        this.initFieldsAbContext()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, this.commonStrings.CONSTRUCTOR)
        this.propertiesHashMap = propertiesHashMap
        this.pageContext = pageContext

proc newAbContext*(propertiesHashMap: HashMap, pageContext: PageContext): AbContext =
    result = jnewNamed(AbContext(), "org.allbinary.business.context.AbContext")
    initAbContext(result, propertiesHashMap, pageContext)

method getWeblisketSession*(this: AbContext): WeblisketSessionInterface {.base, discardable.} =
        return newWeblisketSession(this.propertiesHashMap, this.pageContext)

method getPageContext*(this: AbContext): PageContext {.base, discardable.} =
        return this.pageContext

method getPropertiesHashMap*(this: AbContext): HashMap {.base, discardable.} =
        return this.propertiesHashMap

