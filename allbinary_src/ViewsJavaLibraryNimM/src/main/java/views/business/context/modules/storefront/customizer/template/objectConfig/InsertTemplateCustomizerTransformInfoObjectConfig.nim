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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import views/business/context/modules/storefront/customizer/template/objectConfig/NoTemplateTransformInfoObjectConfig as NoTemplateTransformInfoObjectConfigModule
export NoTemplateTransformInfoObjectConfigModule

type
    InsertTemplateCustomizerTransformInfoObjectConfig* = ref object of NoTemplateTransformInfoObjectConfig
        logUtilOfInsertTemplateCustomizerTransformInfoObjectConfig*: LogUtil

proc newInsertTemplateCustomizerTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface): InsertTemplateCustomizerTransformInfoObjectConfig
proc newInsertTemplateCustomizerTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, document: Document): InsertTemplateCustomizerTransformInfoObjectConfig
proc newInsertTemplateCustomizerTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, name: string, `type`: string): InsertTemplateCustomizerTransformInfoObjectConfig
proc initInsertTemplateCustomizerTransformInfoObjectConfig*(this: InsertTemplateCustomizerTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface)
proc initInsertTemplateCustomizerTransformInfoObjectConfig*(this: InsertTemplateCustomizerTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, document: Document)
proc initInsertTemplateCustomizerTransformInfoObjectConfig*(this: InsertTemplateCustomizerTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, name: string, `type`: string)
method set*(this: InsertTemplateCustomizerTransformInfoObjectConfig, aParentViewName: string) {.base.}

import org/allbinary/logic/visual/transform/info/TransformInfoDomNodeView as TransformInfoDomNodeViewModule
export TransformInfoDomNodeViewModule
import org/allbinary/logic/visual/transform/info/TransformInfosData as TransformInfosDataModule
export TransformInfosDataModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInsertTemplateCustomizerTransformInfoObjectConfig(this: InsertTemplateCustomizerTransformInfoObjectConfig) =
    this.logUtilOfInsertTemplateCustomizerTransformInfoObjectConfig = LogUtil.getInstance()
    discard

proc initInsertTemplateCustomizerTransformInfoObjectConfig*(this: InsertTemplateCustomizerTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface) =
        initNoTemplateTransformInfoObjectConfig(this, transformInfoInterface)
        this.initFieldsInsertTemplateCustomizerTransformInfoObjectConfig()

proc newInsertTemplateCustomizerTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface): InsertTemplateCustomizerTransformInfoObjectConfig =
    result = jnewNamed(InsertTemplateCustomizerTransformInfoObjectConfig(), "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig")
    initInsertTemplateCustomizerTransformInfoObjectConfig(result, transformInfoInterface)

proc initInsertTemplateCustomizerTransformInfoObjectConfig*(this: InsertTemplateCustomizerTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, document: Document) =
        initNoTemplateTransformInfoObjectConfig(this, transformInfoInterface, document)
        this.initFieldsInsertTemplateCustomizerTransformInfoObjectConfig()
        this.setDocument(this.generate(this.toXmlDoc()))

proc newInsertTemplateCustomizerTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, document: Document): InsertTemplateCustomizerTransformInfoObjectConfig =
    result = jnewNamed(InsertTemplateCustomizerTransformInfoObjectConfig(), "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig")
    initInsertTemplateCustomizerTransformInfoObjectConfig(result, transformInfoInterface, document)

proc initInsertTemplateCustomizerTransformInfoObjectConfig*(this: InsertTemplateCustomizerTransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, name: string, `type`: string) =
        initNoTemplateTransformInfoObjectConfig(this, transformInfoInterface, name, `type`)
        this.initFieldsInsertTemplateCustomizerTransformInfoObjectConfig()
        this.setDocument(this.generate(this.toXmlDoc()))

proc newInsertTemplateCustomizerTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, name: string, `type`: string): InsertTemplateCustomizerTransformInfoObjectConfig =
    result = jnewNamed(InsertTemplateCustomizerTransformInfoObjectConfig(), "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig")
    initInsertTemplateCustomizerTransformInfoObjectConfig(result, transformInfoInterface, name, `type`)

method set*(this: InsertTemplateCustomizerTransformInfoObjectConfig, aParentViewName: string) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfInsertTemplateCustomizerTransformInfoObjectConfig.putF(jstr("Setting: ") & jstr(aParentViewName), this, "set()")
        var document: Document = this.toXmlDoc()
        var parentComponentsNodeList: NodeList = document.getElementsByTagName(TransformInfosData.getInstance().NAME)
        if (not jIsNil(parentComponentsNodeList)) and parentComponentsNodeList.getLength() > 0:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertTemplateCustomizerTransformInfoObjectConfig.putF("Replacing", this, "set()")
            var componentNode: Node = parentComponentsNodeList.item(0).getChildNodes().item(0)
            if (not jIsNil(componentNode)):
                document.removeChild(componentNode)
            parentComponentsNodeList.item(0).appendChild(newTransformInfoDomNodeView(aParentViewName).toXmlNode(document))
            discard
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertTemplateCustomizerTransformInfoObjectConfig.putF("Setting", this, "set()")
            var objectConfigNode: Node = document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0)
            var parentComponentsNode: Node = document.createElement(TransformInfosData.getInstance().NAME)
            objectConfigNode.appendChild(parentComponentsNode)
            var transformInfoDomNodeView: TransformInfoDomNodeView = newTransformInfoDomNodeView(aParentViewName)
            parentComponentsNode.appendChild(transformInfoDomNodeView.toXmlNode(document))

when declared(newInsertTemplateCustomizerTransformInfoObjectConfigHook1):
    newInsertTemplateCustomizerTransformInfoObjectConfigHook1 = proc (transformInfoInterface: TransformInfoInterface): NoTemplateTransformInfoObjectConfig = newInsertTemplateCustomizerTransformInfoObjectConfig(transformInfoInterface)

when declared(newInsertTemplateCustomizerTransformInfoObjectConfigHook2):
    newInsertTemplateCustomizerTransformInfoObjectConfigHook2 = proc (transformInfoInterface: TransformInfoInterface, document: Document): NoTemplateTransformInfoObjectConfig = newInsertTemplateCustomizerTransformInfoObjectConfig(transformInfoInterface, document)

when declared(newInsertTemplateCustomizerTransformInfoObjectConfigHook3):
    newInsertTemplateCustomizerTransformInfoObjectConfigHook3 = proc (transformInfoInterface: TransformInfoInterface, name: string, `type`: string): NoTemplateTransformInfoObjectConfig = newInsertTemplateCustomizerTransformInfoObjectConfig(transformInfoInterface, name, `type`)

