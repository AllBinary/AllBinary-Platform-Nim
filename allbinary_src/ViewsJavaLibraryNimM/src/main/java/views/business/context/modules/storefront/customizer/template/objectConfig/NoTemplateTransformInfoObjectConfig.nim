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
# package views.business.context.modules.storefront.customizer.template.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig as TransformInfoObjectConfigModule
export TransformInfoObjectConfigModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    NoTemplateTransformInfoObjectConfig* = ref object of TransformInfoObjectConfig
        logUtilOfNoTemplateTransformInfoObjectConfig*: LogUtil

proc newNoTemplateTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface): NoTemplateTransformInfoObjectConfig
proc newNoTemplateTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, document: Document): NoTemplateTransformInfoObjectConfig
proc newNoTemplateTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, name: string, `type`: string): NoTemplateTransformInfoObjectConfig
proc initNoTemplateTransformInfoObjectConfig*(this: NoTemplateTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface)
proc initNoTemplateTransformInfoObjectConfig*(this: NoTemplateTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, document: Document)
proc initNoTemplateTransformInfoObjectConfig*(this: NoTemplateTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, name: string, `type`: string)
method generate*(this: NoTemplateTransformInfoObjectConfig, objectConfigDocument: Document): Document {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule
import org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil as TransformTemplateCustomizerUtilModule
export TransformTemplateCustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsNoTemplateTransformInfoObjectConfig(this: NoTemplateTransformInfoObjectConfig) =
    this.logUtilOfNoTemplateTransformInfoObjectConfig = LogUtil.getInstance()
    discard

proc initNoTemplateTransformInfoObjectConfig*(this: NoTemplateTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface) =
        initTransformInfoObjectConfig(this, transformInfoInterface)
        this.initFieldsNoTemplateTransformInfoObjectConfig()

proc newNoTemplateTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface): NoTemplateTransformInfoObjectConfig =
    result = jnewNamed(NoTemplateTransformInfoObjectConfig(), "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig")
    initNoTemplateTransformInfoObjectConfig(result, transformInfoInterface)

proc initNoTemplateTransformInfoObjectConfig*(this: NoTemplateTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, document: Document) =
        initTransformInfoObjectConfig(this, transformInfoInterface, document)
        this.initFieldsNoTemplateTransformInfoObjectConfig()
        this.setDocument(this.generate(this.toXmlDoc()))

proc newNoTemplateTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, document: Document): NoTemplateTransformInfoObjectConfig =
    result = jnewNamed(NoTemplateTransformInfoObjectConfig(), "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig")
    initNoTemplateTransformInfoObjectConfig(result, transformInfoInterface, document)

proc initNoTemplateTransformInfoObjectConfig*(this: NoTemplateTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, name: string, `type`: string) =
        initTransformInfoObjectConfig(this, transformInfoInterface, name, `type`)
        this.initFieldsNoTemplateTransformInfoObjectConfig()
        this.setDocument(this.generate(this.toXmlDoc()))

proc newNoTemplateTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, name: string, `type`: string): NoTemplateTransformInfoObjectConfig =
    result = jnewNamed(NoTemplateTransformInfoObjectConfig(), "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig")
    initNoTemplateTransformInfoObjectConfig(result, transformInfoInterface, name, `type`)

method generate*(this: NoTemplateTransformInfoObjectConfig, objectConfigDocument: Document): Document {.base, discardable.} =
        var docString: string = XmlDocumentHelper.toString(objectConfigDocument)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfNoTemplateTransformInfoObjectConfig.putF(jstr("Initial ObjectConfig: ") & jstr(docString), this, "generate()")
        var storeName: string = this.getTransformInfoInterface().getStoreName()
        var viewName: string = this.getTransformInfoInterface().getName()
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        let VARKEY: string = TransformInfoObjectConfigData.getInstance().VARKEY
        hashMap.put(jstr(VARKEY) & jstr(StoreFrontData.getInstance().NAME), storeName)
        hashMap.put(jstr(VARKEY) & jstr(TransformInfoData.getInstance().OWNER), viewName)
        var pageName: string = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), this.getTransformInfoInterface().getStoreName())
        hashMap.put(jstr(VARKEY) & jstr(TransformInfoData.getInstance().PARTIAL), pageName)
        var replace: Replace = newReplace(hashMap)
        var newObjectConfigDocument: Document = DomDocumentHelper.create(replace.all(docString))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfNoTemplateTransformInfoObjectConfig.putF(jstr("Final ObjectConfig: ") & jstr(XmlDocumentHelper.toString(newObjectConfigDocument)), this, "generate()")
        return newObjectConfigDocument

when declared(newNoTemplateTransformInfoObjectConfigHook1):
    newNoTemplateTransformInfoObjectConfigHook1 = proc (transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfig = newNoTemplateTransformInfoObjectConfig(transformInfoInterface)

when declared(newNoTemplateTransformInfoObjectConfigHook2):
    newNoTemplateTransformInfoObjectConfigHook2 = proc (transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfig = newNoTemplateTransformInfoObjectConfig(transformInfoInterface, document)

when declared(newNoTemplateTransformInfoObjectConfigHook3):
    newNoTemplateTransformInfoObjectConfigHook3 = proc (transformInfoInterface: TransformInfoInterface, name: string, `type`: string): TransformInfoObjectConfig = newNoTemplateTransformInfoObjectConfig(transformInfoInterface, name, `type`)

