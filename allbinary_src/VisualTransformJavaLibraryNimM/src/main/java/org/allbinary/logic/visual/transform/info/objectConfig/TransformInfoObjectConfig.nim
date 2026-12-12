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
# package org.allbinary.logic.visual.transform.info.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/NamedNodeMap as NamedNodeMapModule
export NamedNodeMapModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule

type
    TransformInfoObjectConfig* = ref object of TransformInfoObjectConfigInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        ownerTransformInfoInterface*: TransformInfoInterface
        document*: Document
        outputTypeName*: string

proc newTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfig
proc newTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfig
proc newTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, name: string, `type`: string): TransformInfoObjectConfig
proc initTransformInfoObjectConfig*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface)
proc initTransformInfoObjectConfig*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, document: Document)
proc initTransformInfoObjectConfig*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, name: string, `type`: string)
method createDocument*(this: TransformInfoObjectConfig) {.base.}
method getTransformInfoInterface*(this: TransformInfoObjectConfig): TransformInfoInterface {.base, discardable.}
method toXmlDoc*(this: TransformInfoObjectConfig): Document {.discardable.}
method setDocument*(this: TransformInfoObjectConfig, document: Document) {.base.}
method containsView*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface): bool {.discardable.}
method getTemplateAttributes*(this: TransformInfoObjectConfig): NamedNodeMap {.base, discardable.}
method getName*(this: TransformInfoObjectConfig): string {.discardable.}
method setName*(this: TransformInfoObjectConfig, name: string) {.base.}
method getNodeVector*(this: TransformInfoObjectConfig, nodeName: string): BasicArrayList {.base, discardable.}
method getTransformDomNodes*(this: TransformInfoObjectConfig, nodeName: string): BasicArrayList {.base, discardable.}
method getTransforms*(this: TransformInfoObjectConfig, nodeName: string): BasicArrayList {.base, discardable.}
method getTransformsGroup*(this: TransformInfoObjectConfig, group: string): BasicArrayList {.discardable.}
method getTransformDomNodes*(this: TransformInfoObjectConfig): BasicArrayList {.base, discardable.}
method getTransforms*(this: TransformInfoObjectConfig): BasicArrayList {.discardable.}
method getGroupTransforms*(this: TransformInfoObjectConfig): BasicArrayList {.discardable.}
method getParentTransforms*(this: TransformInfoObjectConfig): BasicArrayList {.discardable.}
method getRootNode*(this: TransformInfoObjectConfig): Node {.base, discardable.}
method setOutputTypeName*(this: TransformInfoObjectConfig, outputTypeName: string)
method getOutputTypeName*(this: TransformInfoObjectConfig): string {.discardable.}
method getInputOutputTypeName*(this: TransformInfoObjectConfig): string {.discardable.}
method getInputOutputTypeFile*(this: TransformInfoObjectConfig): string {.discardable.}
method getImportUriPath*(this: TransformInfoObjectConfig): string {.discardable.}
method toString*(this: TransformInfoObjectConfig): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/io/InputOutputTypeData as InputOutputTypeDataModule
export InputOutputTypeDataModule
import org/allbinary/logic/io/OutputTypeData as OutputTypeDataModule
export OutputTypeDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoDomNode as TransformInfoDomNodeModule
export TransformInfoDomNodeModule
import org/allbinary/logic/visual/transform/info/TransformInfosData as TransformInfosDataModule
export TransformInfosDataModule
import org/allbinary/logic/visual/transform/template/XslData as XslDataModule
export XslDataModule
import org/w3c/dom/Attr as AttrModule
export AttrModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectConfig(this: TransformInfoObjectConfig) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    this.outputTypeName = ""
    discard

proc initTransformInfoObjectConfig*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsTransformInfoObjectConfig()
        this.ownerTransformInfoInterface = transformInfoInterface
        this.createDocument()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("TransformInfo: ")
            if (not jIsNil(this.ownerTransformInfoInterface)):
                stringBuffer.append(this.ownerTransformInfoInterface.getName())
                discard
            else:
                stringBuffer.append("No Owner!?#@")
            stringBuffer.append("\nConstructed with document: ")
            stringBuffer.append(this.toString())
            this.logUtil.putF(stringBuffer.toString(), this, "Constructor(TransformInfoInterface)")

proc newTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfig =
    result = jnewNamed(TransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig")
    initTransformInfoObjectConfig(result, transformInfoInterface)

proc initTransformInfoObjectConfig*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, document: Document) =
        this.initFieldsTransformInfoObjectConfig()
        this.ownerTransformInfoInterface = transformInfoInterface
        this.document = document
        var node: Node = DomSearchHelper.getNodeNoThrow(OutputTypeData.getInstance().NAME, this.getRootNode().getChildNodes())
        if (not jIsNil(node)):
            this.setOutputTypeName(DomNodeHelper.getTextNodeValue(node))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("TransformInfo: ")
            if (not jIsNil(this.ownerTransformInfoInterface)):
                stringBuffer.append(this.ownerTransformInfoInterface.getName())
                discard
            else:
                stringBuffer.append("No Owner!?#@")
            stringBuffer.append("\nConstructed with document: ")
            stringBuffer.append(this.toString())
            this.logUtil.putF(stringBuffer.toString(), this, "Constructor(TransformInfoInterface, Document)")

proc newTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfig =
    result = jnewNamed(TransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig")
    initTransformInfoObjectConfig(result, transformInfoInterface, document)

proc initTransformInfoObjectConfig*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface, name: string, `type`: string) =
        this.initFieldsTransformInfoObjectConfig()
        this.ownerTransformInfoInterface = transformInfoInterface
        this.createDocument()
        var configNameAttr: Attr = this.document.createAttribute(TransformInfoObjectConfigData.getInstance().NAME)
        configNameAttr.setValue(name)
        var objectConfigNode: Node = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0)
        objectConfigNode.appendChild(configNameAttr)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("TransformInfo: ")
            if (not jIsNil(this.ownerTransformInfoInterface)):
                stringBuffer.append(this.ownerTransformInfoInterface.getName())
                discard
            else:
                stringBuffer.append("No Owner!?#@")
            stringBuffer.append("\nConstructed with document: ")
            stringBuffer.append(this.toString())
            this.logUtil.putF(stringBuffer.toString(), this, "Constructor(TransformInfoInterface, name, type)")

proc newTransformInfoObjectConfig*(transformInfoInterface: TransformInfoInterface, name: string, `type`: string): TransformInfoObjectConfig =
    result = jnewNamed(TransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig")
    initTransformInfoObjectConfig(result, transformInfoInterface, name, `type`)

method createDocument*(this: TransformInfoObjectConfig) {.base.} =
        this.document = DomDocumentHelper.create()
        var objectConfigNode: Node = this.document.createElement(TransformInfoObjectConfigData.getInstance().NAME)
        this.document.appendChild(objectConfigNode)

method getTransformInfoInterface*(this: TransformInfoObjectConfig): TransformInfoInterface {.base, discardable.} =
        return this.ownerTransformInfoInterface

method toXmlDoc*(this: TransformInfoObjectConfig): Document {.discardable.} =
        return this.document

method setDocument*(this: TransformInfoObjectConfig, document: Document) {.base.} =
        this.document = document

method containsView*(this: TransformInfoObjectConfig, transformInfoInterface: TransformInfoInterface): bool {.discardable.} =
        var objectConfigNode: Node = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0)
        var viewNodeList: NodeList = objectConfigNode.getChildNodes()
        var numberOfViews: int32 = viewNodeList.getLength()
        block:
            var index: int32 = 0
            while index < numberOfViews:
                defer: index = index +% 1
                var viewNode: Node = viewNodeList.item(index)
                var viewAttributes: NamedNodeMap = viewNode.getAttributes()
                var attrNode: Attr = Attr(JObject(viewAttributes.getNamedItem(TransformInfoData.getInstance().NAME)))
                if transformInfoInterface.getName().compareTo(attrNode.getValue()) == 0:
                    return true
        return false

method getTemplateAttributes*(this: TransformInfoObjectConfig): NamedNodeMap {.base, discardable.} =
        var componentNode: Node = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0)
        return componentNode.getAttributes()

method getName*(this: TransformInfoObjectConfig): string {.discardable.} =
        var attrNode: Attr = Attr(JObject(this.getTemplateAttributes().getNamedItem(TransformInfoObjectConfigData.getInstance().NAME)))
        return attrNode.getValue()

method setName*(this: TransformInfoObjectConfig, name: string) {.base.} =
        var attrNode: Attr = Attr(JObject(this.getTemplateAttributes().getNamedItem(TransformInfoObjectConfigData.getInstance().NAME)))
        attrNode.setValue(name)

method getNodeVector*(this: TransformInfoObjectConfig, nodeName: string): BasicArrayList {.base, discardable.} =
        var componentsNodeList: NodeList = this.document.getElementsByTagName(nodeName)
        if (not jIsNil(componentsNodeList)) and componentsNodeList.getLength() > 0:
            var viewNodeVector: BasicArrayList = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, componentsNodeList.item(0).getChildNodes())
            var numberOfViews: int32 = viewNodeVector.size()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Number Of ")
                stringBuffer.append(nodeName)
                stringBuffer.append(" Nodes: ")
                stringBuffer.appendint(numberOfViews)
                this.logUtil.putF(stringBuffer.toString(), this, "getNodeVector(nodename)")
            return viewNodeVector
        return newBasicArrayListD()

method getTransformDomNodes*(this: TransformInfoObjectConfig, nodeName: string): BasicArrayList {.base, discardable.} =
        var viewVector: BasicArrayList = newBasicArrayListD()
        var viewNodeVector: BasicArrayList = this.getNodeVector(nodeName)
        let size: int32 = viewNodeVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var viewNode: Node = Node(JObject(viewNodeVector.get(index)))
                viewVector.add(newTransformInfoDomNode(viewNode))
        return viewVector

method getTransforms*(this: TransformInfoObjectConfig, nodeName: string): BasicArrayList {.base, discardable.} =
        var viewVector: BasicArrayList = newBasicArrayListD()
        var viewNodeVector: BasicArrayList = this.getNodeVector(nodeName)
        let size: int32 = viewNodeVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var viewNode: Node = Node(JObject(viewNodeVector.get(index)))
                viewVector.add(newTransformInfoDomNode(viewNode).getTransformInfoInterface())
        return viewVector

method getTransformsGroup*(this: TransformInfoObjectConfig, group: string): BasicArrayList {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Started: ") & jstr(group), this, "getTransformsGroup()")
        var viewVector: BasicArrayList = newBasicArrayListD()
        let GROUP: string = TransformInfosData.getInstance().GROUP
        var componentsNodeList: NodeList = this.document.getElementsByTagName(GROUP)
        if (not jIsNil(componentsNodeList)) and componentsNodeList.getLength() > 0:
            var componentsNode: Node = componentsNodeList.item(0)
            var length: int32 = componentsNodeList.getLength()
            block:
                var index: int32 = 0
                while index < length:
                    defer: index = index +% 1
                    var node: Node = componentsNodeList.item(index)
                    var attributes: NamedNodeMap = node.getAttributes()
                    var attrNode: Attr = Attr(JObject(attributes.getNamedItem(GROUP)))
                    var value: string = attrNode.getValue()
                    if jCompareTo(value, group) == 0:
                        componentsNode = node
                        break
            var viewNodeVector: BasicArrayList = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, componentsNode.getChildNodes())
            var numberOfViews: int32 = viewNodeVector.size()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Number Of Nodes: ") & jstr(numberOfViews), this, "getTransformsGroup()")
            let size: int32 = viewNodeVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var viewNode: Node = Node(JObject(viewNodeVector.get(index)))
                    viewVector.add(newTransformInfoDomNode(viewNode))
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                if (jIsNil(componentsNodeList)):
                    this.logUtil.putF("Number Of Nodes: NULL", this, "getTransformsGroup()")
                    discard
                else:
                    this.logUtil.putF("Number Of Nodes: 0", this, "getTransformsGroup()")
        return viewVector

method getTransformDomNodes*(this: TransformInfoObjectConfig): BasicArrayList {.base, discardable.} =
        return this.getTransformDomNodes(TransformInfosData.getInstance().GROUP)

method getTransforms*(this: TransformInfoObjectConfig): BasicArrayList {.discardable.} =
        return this.getTransforms(TransformInfosData.getInstance().NAME)

method getGroupTransforms*(this: TransformInfoObjectConfig): BasicArrayList {.discardable.} =
        return this.getTransforms(TransformInfosData.getInstance().GROUP)

method getParentTransforms*(this: TransformInfoObjectConfig): BasicArrayList {.discardable.} =
        return this.getTransforms(TransformInfoData.getInstance().PARENT)

method getRootNode*(this: TransformInfoObjectConfig): Node {.base, discardable.} =
        return this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0)

method setOutputTypeName*(this: TransformInfoObjectConfig, outputTypeName: string) =
        this.outputTypeName = outputTypeName

method getOutputTypeName*(this: TransformInfoObjectConfig): string {.discardable.} =
        return this.outputTypeName

method getInputOutputTypeName*(this: TransformInfoObjectConfig): string {.discardable.} =
        var node: Node = DomSearchHelper.getNode(InputOutputTypeData.getInstance().NAME, this.getRootNode().getChildNodes())
        return DomNodeHelper.getTextNodeValue(node)

method getInputOutputTypeFile*(this: TransformInfoObjectConfig): string {.discardable.} =
        var node: Node = DomSearchHelper.getNode(InputOutputTypeData.getInstance().FILE, this.getRootNode().getChildNodes())
        return DomNodeHelper.getTextNodeValue(node)

method getImportUriPath*(this: TransformInfoObjectConfig): string {.discardable.} =
        var node: Node = DomSearchHelper.getNode(XslData.getInstance().ROOT_IMPORT_URI, this.getRootNode().getChildNodes())
        return DomNodeHelper.getTextNodeValue(node)

method toString*(this: TransformInfoObjectConfig): string {.discardable.} =
        try:
            if (not jIsNil(this.document)):
                return XmlDocumentHelper.toString(this.document)
            else:
                return ""
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.putF("DOM Document error", this, this.commonStrings.TOSTRING)
            return ""

