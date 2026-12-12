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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/info/TransformInfoProperties as TransformInfoPropertiesModule
export TransformInfoPropertiesModule

type
    TransformInfoPropertiesFactory* = ref object of JObject
        logUtil*: LogUtil

proc newTransformInfoPropertiesFactory*(): TransformInfoPropertiesFactory
proc initTransformInfoPropertiesFactory*(this: TransformInfoPropertiesFactory)
proc getInstance*(t: typedesc[TransformInfoPropertiesFactory]): TransformInfoPropertiesFactory {.discardable.}
method getInstance*(this: TransformInfoPropertiesFactory, node: Node): TransformInfoProperties {.base, discardable.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/w3c/dom/Attr as AttrModule
export AttrModule
import org/w3c/dom/NamedNodeMap as NamedNodeMapModule
export NamedNodeMapModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule

var TransformInfoPropertiesFactory_instanceValue: TransformInfoPropertiesFactory
var TransformInfoPropertiesFactory_instanceSet = false
var TransformInfoPropertiesFactory_instanceFailed = false
proc instance*(t: typedesc[TransformInfoPropertiesFactory]): TransformInfoPropertiesFactory =
    if not TransformInfoPropertiesFactory_instanceSet:
        TransformInfoPropertiesFactory_instanceSet = true
        try:
            TransformInfoPropertiesFactory_instanceValue = newTransformInfoPropertiesFactory()
        except JException:
            TransformInfoPropertiesFactory_instanceFailed = true
            raise
    elif TransformInfoPropertiesFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoPropertiesFactory")
    TransformInfoPropertiesFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoPropertiesFactory(this: TransformInfoPropertiesFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformInfoPropertiesFactory]): TransformInfoPropertiesFactory {.discardable.} =
        return TransformInfoPropertiesFactory.instance

proc initTransformInfoPropertiesFactory*(this: TransformInfoPropertiesFactory) =
        this.initFieldsTransformInfoPropertiesFactory()
        discard

proc newTransformInfoPropertiesFactory*(): TransformInfoPropertiesFactory =
    result = jnewNamed(TransformInfoPropertiesFactory(), "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory")
    initTransformInfoPropertiesFactory(result)

method getInstance*(this: TransformInfoPropertiesFactory, node: Node): TransformInfoProperties {.base, discardable.} =
        let transformInfoChildNodeList: NodeList = node.getChildNodes()
        let transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        let attributes: NamedNodeMap = node.getAttributes()
        let attrNode: Attr = Attr(JObject(attributes.getNamedItem(transformInfoData.NAME)))
        let name: string = attrNode.getValue()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr(jstr(CommonLabels.getInstance().NEXT) & jstr(" View Name: ")) & jstr(name), this, "toTransformInfoPropertiesHashMap()")
        let labelNode: Node = DomSearchHelper.getNodeNoThrow(transformInfoData.LABEL, transformInfoChildNodeList)
        var label: string = DomNodeHelper.getTextNodesValue(labelNode)
        if (jIsNil(label)):
            label = name
        let descriptionNode: Node = DomSearchHelper.getNode(transformInfoData.DESCRIPTION, transformInfoChildNodeList)
        let description: string = DomNodeHelper.getTextNodesValue(descriptionNode)
        let objectFileNode: Node = DomSearchHelper.getNode(transformInfoData.OBJECTFILENAME, transformInfoChildNodeList)
        let objectFileName: string = DomNodeHelper.getTextNodeValue(objectFileNode)
        let objectConfigFileNode: Node = DomSearchHelper.getNode(transformInfoData.OBJECTCONFIGFILENAME, transformInfoChildNodeList)
        let objectConfigFileName: string = DomNodeHelper.getTextNodeValue(objectConfigFileNode)
        let templateFileNode: Node = DomSearchHelper.getNode(transformInfoData.TEMPLATEFILENAME, transformInfoChildNodeList)
        let templateFileName: string = DomNodeHelper.getTextNodeValue(templateFileNode)
        let transformInfoProperties: TransformInfoProperties = newTransformInfoProperties(name, label, description, objectFileName, objectConfigFileName, templateFileName)
        return transformInfoProperties

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoPropertiesFactory() {.used.} =
        discard TransformInfoPropertiesFactory.getInstance()
        discard TransformInfoPropertiesFactory.instance


when defined(jClinits):
    proc jclinitTransformInfoPropertiesFactory*() =
        discard TransformInfoPropertiesFactory.instance


