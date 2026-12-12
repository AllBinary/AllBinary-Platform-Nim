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
# package tags.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/TransformTag as TransformTagModule
export TransformTagModule

type
    GenericViewTag* = ref object of TransformTag
        logUtilOfGenericViewTag*: LogUtil
        output*: string
        file*: string

proc newGenericViewTag*(): GenericViewTag
proc initGenericViewTag*(this: GenericViewTag)
method setOutput*(this: GenericViewTag, value: string)
method setFile*(this: GenericViewTag, value: string)

import org/allbinary/logic/io/InputOutputTypeData as InputOutputTypeDataModule
export InputOutputTypeDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsGenericViewTag(this: GenericViewTag) =
    this.logUtilOfGenericViewTag = LogUtil.getInstance()
    this.output = ""
    this.file = ""
    discard

proc initGenericViewTag*(this: GenericViewTag) =
        initTransformTag(this)
        this.initFieldsGenericViewTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfGenericViewTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newGenericViewTag*(): GenericViewTag =
    result = jnewNamed(GenericViewTag(), "tags.generic.GenericViewTag")
    initGenericViewTag(result)

method setOutput*(this: GenericViewTag, value: string) =
        this.output = value
        this.getPropertiesHashMap().put(InputOutputTypeData.getInstance().NAME, this.output)

method setFile*(this: GenericViewTag, value: string) =
        this.file = value
        this.getPropertiesHashMap().put(InputOutputTypeData.getInstance().FILE, this.file)

when declared(newGenericViewTagHook0):
    newGenericViewTagHook0 = proc (): TransformTag = newGenericViewTag()

