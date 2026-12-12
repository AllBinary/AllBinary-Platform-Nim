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
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoDomNode* = ref object of JObject
        logUtil*: LogUtil
        transformInfoInterface*: TransformInfoInterface
        mappedName*: string

proc newTransformInfoDomNode*(node: Node): TransformInfoDomNode
proc newTransformInfoDomNode*(transformInfoInterface: TransformInfoInterface): TransformInfoDomNode
proc newTransformInfoDomNode*(transformInfoInterface: TransformInfoInterface, mappedName: string): TransformInfoDomNode
proc newTransformInfoDomNode*(name: string, mappedName: string): TransformInfoDomNode
proc initTransformInfoDomNode*(this: TransformInfoDomNode, node: Node)
proc initTransformInfoDomNode*(this: TransformInfoDomNode, transformInfoInterface: TransformInfoInterface)
proc initTransformInfoDomNode*(this: TransformInfoDomNode, transformInfoInterface: TransformInfoInterface, mappedName: string)
proc initTransformInfoDomNode*(this: TransformInfoDomNode, name: string, mappedName: string)
method getTransformInfoInterface*(this: TransformInfoDomNode): TransformInfoInterface {.base, discardable.}
method getMappedName*(this: TransformInfoDomNode): string {.base, discardable.}
method getReplaceKey*(this: TransformInfoDomNode): string {.base, discardable.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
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
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoDomNode(this: TransformInfoDomNode) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initTransformInfoDomNode*(this: TransformInfoDomNode, node: Node) =
        this.initFieldsTransformInfoDomNode()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Constructing TransformInfo From TransformInfoDomNode: ") & jstr(node.getNodeName()), this, "TransformInfoDomNode(Node node)")
        var transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        var attributes: NamedNodeMap = node.getAttributes()
        var attrNode: Attr = Attr(JObject(attributes.getNamedItem(transformInfoData.NAME)))
        var name: string = attrNode.getValue()
        var nodeList: NodeList = node.getChildNodes()
        if nodeList.getLength() > 1:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Constructing Complete TransformInfo Node For: ")
                stringBuffer.append(name)
                stringBuffer.append(" with ")
                stringBuffer.appendint(int32(nodeList.getLength()))
                stringBuffer.append(" children")
                this.logUtil.putF(stringBuffer.toString(), this, "TransformInfoObjectConfigComponent(Node node)")
            var objectFileNameNode: Node = DomSearchHelper.getNode(transformInfoData.OBJECTFILENAME, nodeList)
            var objectFileName: string = DomNodeHelper.getTextNodeValue(objectFileNameNode)
            var objectConfigFileNameNode: Node = DomSearchHelper.getNode(transformInfoData.OBJECTCONFIGFILENAME, nodeList)
            var objectConfigFileName: string = DomNodeHelper.getTextNodeValue(objectConfigFileNameNode)
            var templateFileNameNode: Node = DomSearchHelper.getNode(transformInfoData.TEMPLATEFILENAME, nodeList)
            var templateFileName: string = DomNodeHelper.getTextNodeValue(templateFileNameNode)
            var dataFileNameNode: Node = DomSearchHelper.getNode(transformInfoData.DATAFILENAME, nodeList)
            var dataFileName: string = DomNodeHelper.getTextNodeValue(dataFileNameNode)
            this.transformInfoInterface = TransformInfoInterface(JObject(newTransformInfo(name, objectFileName, objectConfigFileName, templateFileName, dataFileName)))
            discard
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Constructing Partial TransformInfo Node For: ")
                stringBuffer.append(name)
                stringBuffer.append(" with ")
                stringBuffer.appendint(int32(nodeList.getLength()))
                stringBuffer.append(" children")
                this.logUtil.putF(stringBuffer.toString(), this, "TransformInfoObjectConfigComponent(Node node)")
            this.transformInfoInterface = TransformInfoInterface(JObject(newTransformInfo(name)))
        var templateAttrNode: Attr = Attr(JObject(attributes.getNamedItem(transformInfoData.MAPPED)))
        if (not jIsNil(templateAttrNode)):
            this.mappedName = templateAttrNode.getValue()
            discard
        else:
            this.mappedName = this.getTransformInfoInterface().getName()

proc newTransformInfoDomNode*(node: Node): TransformInfoDomNode =
    result = jnewNamed(TransformInfoDomNode(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNode")
    initTransformInfoDomNode(result, node)

proc initTransformInfoDomNode*(this: TransformInfoDomNode, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsTransformInfoDomNode()
        this.transformInfoInterface = transformInfoInterface
        this.mappedName = transformInfoInterface.getName()

proc newTransformInfoDomNode*(transformInfoInterface: TransformInfoInterface): TransformInfoDomNode =
    result = jnewNamed(TransformInfoDomNode(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNode")
    initTransformInfoDomNode(result, transformInfoInterface)

proc initTransformInfoDomNode*(this: TransformInfoDomNode, transformInfoInterface: TransformInfoInterface, mappedName: string) =
        this.initFieldsTransformInfoDomNode()
        this.transformInfoInterface = transformInfoInterface
        this.mappedName = mappedName

proc newTransformInfoDomNode*(transformInfoInterface: TransformInfoInterface, mappedName: string): TransformInfoDomNode =
    result = jnewNamed(TransformInfoDomNode(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNode")
    initTransformInfoDomNode(result, transformInfoInterface, mappedName)

proc initTransformInfoDomNode*(this: TransformInfoDomNode, name: string, mappedName: string) =
        this.initFieldsTransformInfoDomNode()
        this.transformInfoInterface = newTransformInfo(name)
        this.mappedName = mappedName

proc newTransformInfoDomNode*(name: string, mappedName: string): TransformInfoDomNode =
    result = jnewNamed(TransformInfoDomNode(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNode")
    initTransformInfoDomNode(result, name, mappedName)

method getTransformInfoInterface*(this: TransformInfoDomNode): TransformInfoInterface {.base, discardable.} =
        return this.transformInfoInterface

method getMappedName*(this: TransformInfoDomNode): string {.base, discardable.} =
        return this.mappedName

method getReplaceKey*(this: TransformInfoDomNode): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("<transform:component name=\"")
        stringBuffer.append("body")
        stringBuffer.append("\"/>")
        var key: string = stringBuffer.toString()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Component Key: ") & jstr(key), this, "getReplaceKey()")
        return key

