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
# package workflows.template.data

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    Properties* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        propertiesHashMap*: HashMap

proc newProperties*(): Properties
proc initProperties*(this: Properties)
method getPropertiesHashMap*(this: Properties): HashMap {.base, discardable.}
method doEndTag*(this: Properties): int32 {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsProperties(this: Properties) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initProperties*(this: Properties) =
        this.initFieldsProperties()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtil.putF("Start/Tag", this, this.commonStrings.CONSTRUCTOR)
        this.propertiesHashMap = StdUtil.getInstance().createHashMap()

proc newProperties*(): Properties =
    result = jnewNamed(Properties(), "workflows.template.data.Properties")
    initProperties(result)

method getPropertiesHashMap*(this: Properties): HashMap {.base, discardable.} =
        return this.propertiesHashMap

method doEndTag*(this: Properties): int32 {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtil.putF("Tag Ended", this, "doEndTag")
        this.propertiesHashMap = StdUtil.getInstance().createHashMap()
        return TagSupport.EVAL_PAGE

