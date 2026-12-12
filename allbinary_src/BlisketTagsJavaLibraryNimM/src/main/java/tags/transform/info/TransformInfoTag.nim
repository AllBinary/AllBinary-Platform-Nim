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
# package tags.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/ModifyTag as ModifyTagModule
export ModifyTagModule

type
    TransformInfoTag* = ref object of ModifyTag
        logUtilOfTransformInfoTag*: LogUtil
        name*: string
        storeName*: string
        objectFile*: string
        anyType*: string
        objectConfigFile*: string
        objectConfig*: string
        templateFile*: string
        `template`*: string
        dataFile*: string
        data*: string
        `type`*: string

proc newTransformInfoTag*(): TransformInfoTag
proc newTransformInfoTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): TransformInfoTag
proc initTransformInfoTag*(this: TransformInfoTag)
proc initTransformInfoTag*(this: TransformInfoTag, tagHelperFactoryInterface: TagHelperFactoryInterface)
method setName*(this: TransformInfoTag, value: string)
method setStoreName*(this: TransformInfoTag, value: string)
method setObjectFile*(this: TransformInfoTag, value: string)
method setObject*(this: TransformInfoTag, value: string)
method setTemplateFile*(this: TransformInfoTag, value: string)
method setTemplate*(this: TransformInfoTag, value: string)
method setDataFile*(this: TransformInfoTag, value: string)
method setData*(this: TransformInfoTag, value: string)
method setObjectConfigFile*(this: TransformInfoTag, value: string)
method setObjectConfig*(this: TransformInfoTag, value: string)
method setType*(this: TransformInfoTag, value: string)
method getName*(this: TransformInfoTag): string {.discardable.}
method getObjectFile*(this: TransformInfoTag): string {.discardable.}
method doStartTag*(this: TransformInfoTag): int32 {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/io/OutputTypeData as OutputTypeDataModule
export OutputTypeDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import taghelpers/transform/info/TransformInfoRequestHelperFactory as TransformInfoRequestHelperFactoryModule
export TransformInfoRequestHelperFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoTag(this: TransformInfoTag) =
    this.logUtilOfTransformInfoTag = LogUtil.getInstance()
    this.name = ""
    this.storeName = ""
    this.objectFile = ""
    this.anyType = ""
    this.objectConfigFile = ""
    this.objectConfig = ""
    this.templateFile = ""
    this.`template` = ""
    this.dataFile = ""
    this.data = ""
    this.`type` = ""
    discard

proc initTransformInfoTag*(this: TransformInfoTag) =
        initModifyTag(this, newTransformInfoRequestHelperFactory())
        this.initFieldsTransformInfoTag()

proc newTransformInfoTag*(): TransformInfoTag =
    result = jnewNamed(TransformInfoTag(), "tags.transform.info.TransformInfoTag")
    initTransformInfoTag(result)

proc initTransformInfoTag*(this: TransformInfoTag, tagHelperFactoryInterface: TagHelperFactoryInterface) =
        initModifyTag(this, tagHelperFactoryInterface)
        this.initFieldsTransformInfoTag()

proc newTransformInfoTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): TransformInfoTag =
    result = jnewNamed(TransformInfoTag(), "tags.transform.info.TransformInfoTag")
    initTransformInfoTag(result, tagHelperFactoryInterface)

method setName*(this: TransformInfoTag, value: string) =
        this.name = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().NAME, this.name)

method setStoreName*(this: TransformInfoTag, value: string) =
        this.storeName = value
        this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName)

method setObjectFile*(this: TransformInfoTag, value: string) =
        this.objectFile = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECTFILENAME, this.objectFile)

method setObject*(this: TransformInfoTag, value: string) =
        this.anyType = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECT, this.anyType)

method setTemplateFile*(this: TransformInfoTag, value: string) =
        this.templateFile = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATEFILENAME, this.templateFile)

method setTemplate*(this: TransformInfoTag, value: string) =
        this.`template` = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATE, this.`template`)

method setDataFile*(this: TransformInfoTag, value: string) =
        this.dataFile = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().DATAFILENAME, this.dataFile)

method setData*(this: TransformInfoTag, value: string) =
        this.data = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().DATA, this.data)

method setObjectConfigFile*(this: TransformInfoTag, value: string) =
        this.objectConfigFile = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECTCONFIGFILENAME, this.objectConfigFile)

method setObjectConfig*(this: TransformInfoTag, value: string) =
        this.objectConfig = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().OBJECTCONFIG, this.objectConfig)

method setType*(this: TransformInfoTag, value: string) =
        this.`type` = value
        this.getPropertiesHashMap().put(OutputTypeData.getInstance().NAME, this.`type`)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfTransformInfoTag.putF(jstr("TransformInfoTag type set: ") & jstr(this.`type`), this, "setType")

method getName*(this: TransformInfoTag): string {.discardable.} =
        return this.name

method getObjectFile*(this: TransformInfoTag): string {.discardable.} =
        return this.objectFile

method doStartTag*(this: TransformInfoTag): int32 {.discardable.} =
        try:
            return procCall(ModifyTag(this).doStartTag())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return ModifyTag.SKIP_BODY

when declared(newTransformInfoTagHook0):
    newTransformInfoTagHook0 = proc (): ModifyTag = newTransformInfoTag()

when declared(newTransformInfoTagHook1):
    newTransformInfoTagHook1 = proc (tagHelperFactoryInterface: TagHelperFactoryInterface): ModifyTag = newTransformInfoTag(tagHelperFactoryInterface)

