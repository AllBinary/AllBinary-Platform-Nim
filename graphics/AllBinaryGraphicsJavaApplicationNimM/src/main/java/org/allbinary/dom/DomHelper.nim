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
# package org.allbinary.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/File as FileModule
export FileModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule

type
    DomHelper* = ref object of JObject
        logUtil*: LogUtil

proc newDomHelper*(): DomHelper
proc initDomHelper*(this: DomHelper)
proc getInstance*(t: typedesc[DomHelper]): DomHelper {.discardable.}
method createDocument*(this: DomHelper): Document {.base, discardable.}
method createDocument*(this: DomHelper, xmlFile: JFile): Document {.base, discardable.}
method toString*(this: DomHelper, document: Document): string {.base, discardable.}
method save*(this: DomHelper, file: JFile, document: Document) {.base.}
method getChildNodeList*(this: DomHelper, nodeName: string, nodeList: NodeList): NodeList {.base, discardable.}
method getChildrenWithoutTextNodes*(this: DomHelper, nodeName: string, nodeList: NodeList): BasicArrayList {.base, discardable.}
method getWithoutTextNodes*(this: DomHelper, nodeList: NodeList): BasicArrayList {.base, discardable.}
method searchNodeList*(this: DomHelper, nodeName: string, nodeList: NodeList): Node {.base, discardable.}
method searchNodeList*(this: DomHelper, nodeName: string, nodeList: BasicArrayList): Node {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var DomHelper_instanceValue: DomHelper
var DomHelper_instanceSet = false
var DomHelper_instanceFailed = false
proc instance*(t: typedesc[DomHelper]): DomHelper =
    if not DomHelper_instanceSet:
        DomHelper_instanceSet = true
        try:
            DomHelper_instanceValue = newDomHelper()
        except JException:
            DomHelper_instanceFailed = true
            raise
    elif DomHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DomHelper")
    DomHelper_instanceValue


# Java field initializers run after the base initializer
proc initFieldsDomHelper(this: DomHelper) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[DomHelper]): DomHelper {.discardable.} =
        return DomHelper.instance

proc initDomHelper*(this: DomHelper) =
        this.initFieldsDomHelper()
        discard

proc newDomHelper*(): DomHelper =
    result = jnewNamed(DomHelper(), "org.allbinary.dom.DomHelper")
    initDomHelper(result)

method createDocument*(this: DomHelper): Document {.base, discardable.} =
        try:
            var factory: DocumentBuilderFactory = DocumentBuilderFactory.newInstance()
            var builder: DocumentBuilder = factory.newDocumentBuilder()
            var document: Document = builder.newDocument()
            return document
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return nil

method createDocument*(this: DomHelper, xmlFile: JFile): Document {.base, discardable.} =
        try:
            var factory: DocumentBuilderFactory = DocumentBuilderFactory.newInstance()
            var builder: DocumentBuilder = factory.newDocumentBuilder()
            var document: Document = builder.parse(xmlFile)
            return document
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method toString*(this: DomHelper, document: Document): string {.base, discardable.} =
        try:
            var domSource: DOMSource = newDOMSource(document)
            var byteArrayOutputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            var streamResult: StreamResult = newStreamResult(byteArrayOutputStream)
            var copyTransformerFactory: TransformerFactory = TransformerFactory.newInstance()
            var copyTransformer: Transformer = copyTransformerFactory.newTransformer()
            copyTransformer.transform(domSource, streamResult)
            return byteArrayOutputStream.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method save*(this: DomHelper, file: JFile, document: Document) {.base.} =
        try:
            var copyTransformerFactory: TransformerFactory = TransformerFactory.newInstance()
            var copyTransformer: Transformer = copyTransformerFactory.newTransformer()
            var domSource: DOMSource = newDOMSource(document)
            file.createNewFile()
            var streamResult: StreamResult = newStreamResult(file)
            copyTransformer.transform(domSource, streamResult)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method getChildNodeList*(this: DomHelper, nodeName: string, nodeList: NodeList): NodeList {.base, discardable.} =
        var numberOfNodes: int32 = nodeList.getLength()
        block:
            var index: int32 = 0
            while index < numberOfNodes:
                defer: index = index +% 1
                var node: Node = nodeList.item(index)
                if node.getNodeName().compareTo(nodeName) == 0:
                    return node.getChildNodes()
        raise newJException("Exception", jstr(nodeName) & jstr(" Node Not Found"))

method getChildrenWithoutTextNodes*(this: DomHelper, nodeName: string, nodeList: NodeList): BasicArrayList {.base, discardable.} =
        var list: BasicArrayList = newBasicArrayListD()
        var childNodeList: NodeList = this.getChildNodeList(nodeName, nodeList)
        var numberOfChildren: int32 = childNodeList.getLength()
        block:
            var index: int32 = 0
            while index < numberOfChildren:
                defer: index = index +% 1
                var node: Node = childNodeList.item(index)
                if node.getNodeType() != Node.TEXT_NODE:
                    list.add(node)
        return list

method getWithoutTextNodes*(this: DomHelper, nodeList: NodeList): BasicArrayList {.base, discardable.} =
        var list: BasicArrayList = newBasicArrayListD()
        var numberOfChildren: int32 = nodeList.getLength()
        block:
            var index: int32 = 0
            while index < numberOfChildren:
                defer: index = index +% 1
                var node: Node = nodeList.item(index)
                if node.getNodeType() != Node.TEXT_NODE:
                    list.add(node)
        return list

method searchNodeList*(this: DomHelper, nodeName: string, nodeList: NodeList): Node {.base, discardable.} =
        var numberOfNodes: int32 = nodeList.getLength()
        block:
            var index: int32 = 0
            while index < numberOfNodes:
                defer: index = index +% 1
                var node: Node = nodeList.item(index)
                this.logUtil.putF(jstr("NodeName: ") & jstr(node.getNodeName()), this, "searchNodeList")
                if node.getNodeName().compareTo(nodeName) == 0:
                    return node
        raise newJException("Exception", jstr(nodeName) & jstr(" Node Not Found in search"))

method searchNodeList*(this: DomHelper, nodeName: string, nodeList: BasicArrayList): Node {.base, discardable.} =
        var numberOfNodes: int32 = nodeList.size()
        block:
            var index: int32 = 0
            while index < numberOfNodes:
                defer: index = index +% 1
                var node: Node = Node(JObject(nodeList.get(index)))
                this.logUtil.putF(jstr("NodeName: ") & jstr(node.getNodeName()), this, "searchNodeList")
                if node.getNodeName().compareTo(nodeName) == 0:
                    return node
        raise newJException("Exception", jstr(nodeName) & jstr(" Node Not Found in search"))

when defined(jStaticCheck):
    proc jStaticCheckDomHelper() {.used.} =
        discard DomHelper.getInstance()
        discard DomHelper.instance


when defined(jClinits):
    proc jclinitDomHelper*() =
        discard DomHelper.instance


