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
# package tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CommandTag as CommandTagModule
export CommandTagModule

type
    PropertiesTag* = ref object of CommandTag
        logUtil*: LogUtil
        propertiesHashMap*: HashMap

proc newPropertiesTag*(): PropertiesTag
proc initPropertiesTag*(this: PropertiesTag)
method getPropertiesHashMap*(this: PropertiesTag): HashMap {.discardable.}
method doEndTag*(this: PropertiesTag): int32 {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPropertiesTag(this: PropertiesTag) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initPropertiesTag*(this: PropertiesTag) =
        initCommandTag(this)
        this.initFieldsPropertiesTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.propertiesHashMap = StdUtil.getInstance().createHashMap()

proc newPropertiesTag*(): PropertiesTag =
    result = jnewNamed(PropertiesTag(), "tags.PropertiesTag")
    initPropertiesTag(result)

method getPropertiesHashMap*(this: PropertiesTag): HashMap {.discardable.} =
        return this.propertiesHashMap

method doEndTag*(this: PropertiesTag): int32 {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtil.putF("Tag Ended", this, "doEndTag")
        this.propertiesHashMap = StdUtil.getInstance().createHashMap()
        return CommandTag.EVAL_PAGE

when declared(newPropertiesTagHook0):
    newPropertiesTagHook0 = proc (): CommandTag = newPropertiesTag()

