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
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/PropertiesTag as PropertiesTagModule
export PropertiesTagModule

type
    HelperTag* = ref object of PropertiesTag
        logUtilOfHelperTag*: LogUtil
        tagHelperFactoryInterface*: TagHelperFactoryInterface
        anyType*: JObject

proc newHelperTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): HelperTag
proc initHelperTag*(this: HelperTag, tagHelperFactoryInterface: TagHelperFactoryInterface)
method setHelper*(this: HelperTag)
method getHelper*(this: HelperTag): JObject {.discardable.}
method doEndTag*(this: HelperTag): int32 {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsHelperTag(this: HelperTag) =
    this.logUtilOfHelperTag = LogUtil.getInstance()
    
    
    discard

proc initHelperTag*(this: HelperTag, tagHelperFactoryInterface: TagHelperFactoryInterface) =
        initPropertiesTag(this)
        this.initFieldsHelperTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfHelperTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.tagHelperFactoryInterface = tagHelperFactoryInterface

proc newHelperTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): HelperTag =
    result = jnewNamed(HelperTag(), "tags.HelperTag")
    initHelperTag(result, tagHelperFactoryInterface)

method setHelper*(this: HelperTag) =
        if (jIsNil(this.anyType)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfHelperTag.putF(jstr("Creating TagHelper with: \n") & jstr(this.getPropertiesHashMap().toString()), this, "doStartTag")
            this.anyType = this.tagHelperFactoryInterface.getInstance(this.getPropertiesHashMap(), this.pageContext)

method getHelper*(this: HelperTag): JObject {.discardable.} =
        return this.anyType

method doEndTag*(this: HelperTag): int32 {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfHelperTag.putF("Tag Ended", this, "doEndTag")
        this.anyType = nil
        return procCall(PropertiesTag(this).doEndTag())

when declared(newHelperTagHook1):
    newHelperTagHook1 = proc (tagHelperFactoryInterface: TagHelperFactoryInterface): PropertiesTag = newHelperTag(tagHelperFactoryInterface)

