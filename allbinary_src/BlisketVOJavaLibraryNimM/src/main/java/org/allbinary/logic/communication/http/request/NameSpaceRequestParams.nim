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
# package org.allbinary.logic.communication.http.request

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/communication/http/request/NameSpaceRequestParam as NameSpaceRequestParamModule
export NameSpaceRequestParamModule

#containing string values and other hashmaps of the like
type
    NameSpaceRequestParams* = ref object of RequestParams
        logUtilOfNameSpaceRequestParams*: LogUtil

proc newNameSpaceRequestParams*(): NameSpaceRequestParams
proc newNameSpaceRequestParams*(httpServletRequest: HttpServletRequest): NameSpaceRequestParams
proc newNameSpaceRequestParams*(pageContext: PageContext): NameSpaceRequestParams
proc initNameSpaceRequestParams*(this: NameSpaceRequestParams)
proc initNameSpaceRequestParams*(this: NameSpaceRequestParams, httpServletRequest: HttpServletRequest)
proc initNameSpaceRequestParams*(this: NameSpaceRequestParams, pageContext: PageContext)
method createPackageNode*(this: NameSpaceRequestParams, document: Document, packageName: string, packagePropertiesHashMap: HashMap): Node {.base, discardable.}
method createPackageMultiNode*(this: NameSpaceRequestParams, document: Document, nameSpaceRequestParam: NameSpaceRequestParam, packageName: string, packagePropertiesHashMap: HashMap): Node {.base, discardable.}
method getRootNode*(this: NameSpaceRequestParams, rootElementPackage: string, packagePropertiesHashMap: HashMap, document: Document): Node {.base, discardable.}
method addNewProperties*(this: NameSpaceRequestParams, document: Document, node: Node, nextPackagePropertiesHashMap: HashMap): Node {.base, discardable.}
method isElementValueTextNodeEqual*(this: NameSpaceRequestParams, nextPackagePropertiesHashMap: HashMap, node: Node): bool {.base, discardable.}
method isElementValueTextNodeUnique*(this: NameSpaceRequestParams, nextPackagePropertiesHashMap: HashMap, elementNodeVector: BasicArrayList): int32 {.base, discardable.}
method addChildren*(this: NameSpaceRequestParams, document: Document, rootNode: Node, nameSpaceRequestParam: NameSpaceRequestParam): Document {.base, discardable.}
method addNameSpace*(this: NameSpaceRequestParams, key: string, value: string, document: Document): Document {.base, discardable.}
method toHashMap*(this: NameSpaceRequestParams): HashMap {.discardable.}

import org/allbinary/data/tree/dom/DomData as DomDataModule
export DomDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/http/request/NameSpaceRequestParamData as NameSpaceRequestParamDataModule
export NameSpaceRequestParamDataModule


# Java field initializers run after the base initializer
proc initFieldsNameSpaceRequestParams(this: NameSpaceRequestParams) =
    this.logUtilOfNameSpaceRequestParams = LogUtil.getInstance()
    discard

proc initNameSpaceRequestParams*(this: NameSpaceRequestParams) =
        initRequestParams(this)
        this.initFieldsNameSpaceRequestParams()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF("Constructing empty", this, this.commonStrings.CONSTRUCTOR)

proc newNameSpaceRequestParams*(): NameSpaceRequestParams =
    result = jnewNamed(NameSpaceRequestParams(), "org.allbinary.logic.communication.http.request.NameSpaceRequestParams")
    initNameSpaceRequestParams(result)

proc initNameSpaceRequestParams*(this: NameSpaceRequestParams, httpServletRequest: HttpServletRequest) =
        initRequestParams(this, httpServletRequest)
        this.initFieldsNameSpaceRequestParams()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF("Constructing from HttpServletRequest", this, this.commonStrings.CONSTRUCTOR)

proc newNameSpaceRequestParams*(httpServletRequest: HttpServletRequest): NameSpaceRequestParams =
    result = jnewNamed(NameSpaceRequestParams(), "org.allbinary.logic.communication.http.request.NameSpaceRequestParams")
    initNameSpaceRequestParams(result, httpServletRequest)

proc initNameSpaceRequestParams*(this: NameSpaceRequestParams, pageContext: PageContext) =
        initRequestParams(this, pageContext)
        this.initFieldsNameSpaceRequestParams()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF("Constructing from PageContext", this, this.commonStrings.CONSTRUCTOR)

proc newNameSpaceRequestParams*(pageContext: PageContext): NameSpaceRequestParams =
    result = jnewNamed(NameSpaceRequestParams(), "org.allbinary.logic.communication.http.request.NameSpaceRequestParams")
    initNameSpaceRequestParams(result, pageContext)

method createPackageNode*(this: NameSpaceRequestParams, document: Document, packageName: string, packagePropertiesHashMap: HashMap): Node {.base, discardable.} =
        let node: Node = document.createElement(packageName)
        let propertyKeySet: Set = packagePropertiesHashMap.keySet()
        let propertyKeySetArray: JArray[JObject] = propertyKeySet.toArray()
        let size: int32 = propertyKeySetArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var propertyName: string = jCastString(propertyKeySetArray[index])
                var propertyValue: string = jCastString(packagePropertiesHashMap.get(propertyName))
                var propertyNode: Node = ModDomHelper.createTextNode(document, propertyName, propertyValue)
                node.appendChild(propertyNode)
        return node

method createPackageMultiNode*(this: NameSpaceRequestParams, document: Document, nameSpaceRequestParam: NameSpaceRequestParam, packageName: string, packagePropertiesHashMap: HashMap): Node {.base, discardable.} =
        var beginIndex: int32 = jIndexOf(packageName, uint16(ord('[')))
        var indexValue: string = jSubstring(packageName, beginIndex +% 1, jLength(packageName) -% 1)
        var multiElementPackage: string = jSubstring(packageName, 0, beginIndex)
        var selectedValue: string = nameSpaceRequestParam.getValue()
        var propertyValue: string = jCastString(packagePropertiesHashMap.get(DomData.VALUE))
        if jCompareTo(propertyValue, NameSpaceRequestParamData.VALUE) != 0:
            selectedValue = propertyValue
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr(jstr(jstr("\nAppending Multinode Element: ") & jstr(multiElementPackage)) & jstr("[")) & jstr(indexValue)) & jstr("] ")) & jstr(selectedValue), this, "createPackageMultiNode")
        var nextNode: Node = ModDomHelper.createNameValueNodes(document, multiElementPackage, selectedValue)
        var indexNode: Node = ModDomHelper.createTextNode(document, DomData.INDEX, indexValue)
        nextNode.appendChild(indexNode)
        return nextNode

method getRootNode*(this: NameSpaceRequestParams, rootElementPackage: string, packagePropertiesHashMap: HashMap, document: Document): Node {.base, discardable.} =
        var rootNode: Node = DomSearchHelper.getNodeNoThrow(rootElementPackage, document.getChildNodes())
        if (jIsNil(rootNode)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr(jstr("\nAppending Document Root: ") & jstr("\nElementName: ")) & jstr(rootElementPackage)) & jstr("\nProperties: ")) & jstr(packagePropertiesHashMap.toString()), this, "getRootNode")
            var node: Node = this.createPackageNode(document, rootElementPackage, packagePropertiesHashMap)
            document.appendChild(node)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                this.logUtilOfNameSpaceRequestParams.putF(jstr("\nAppended Document Created: ") & jstr(XmlDocumentHelper.toString(document)), this, "getRootNode")
            return node
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                this.logUtilOfNameSpaceRequestParams.putF("\nUsing Existing Root Node", this, "getRootNode")
            return rootNode

method addNewProperties*(this: NameSpaceRequestParams, document: Document, node: Node, nextPackagePropertiesHashMap: HashMap): Node {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF(newStringMaker().append("\nAdding Any New Properties: ").append(nextPackagePropertiesHashMap.toString()).append("\nto node: ").append(node.getNodeName()).toString(), this, "addNewProperties")
        let propertyNameSet: Set = nextPackagePropertiesHashMap.keySet()
        let propertyNameSetArray: JArray[JObject] = propertyNameSet.toArray()
        let size: int32 = propertyNameSetArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var nextPropertyName: string = jCastString(propertyNameSetArray[index])
                var propertyValue: string = StringUtil.getInstance().getNonNull(jCastString(nextPackagePropertiesHashMap.get(nextPropertyName)))
                var valueNode: Node = DomSearchHelper.getNodeNoThrow(nextPropertyName, node.getChildNodes())
                if (not jIsNil(valueNode)):
                    var existingElementNodeTextNodeValue: string = DomNodeHelper.getTextNodeValue(valueNode)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr("\nIf property: \"") & jstr(nextPropertyName)) & jstr(" is the same as:\n")) & jstr("Node: ")) & jstr(node.getNodeName())) & jstr(" then: ")) & jstr(propertyValue)) & jstr("==")) & jstr(existingElementNodeTextNodeValue), this, "addNewProperties")
                    if jCompareTo(propertyValue, existingElementNodeTextNodeValue) != 0:
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                            this.logUtilOfNameSpaceRequestParams.putF("At least one Property from NameSpaceRequest Package was different from Node", this, "addNewProperties")
                        raise newJException("Exception", "Property Modifications Should Not Occur")
                else:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr("Adding a new Property: ") & jstr(nextPropertyName)) & jstr("=")) & jstr(propertyValue), this, "addNewProperties")
                    var newPropertyNode: Node = ModDomHelper.createTextNode(document, nextPropertyName, propertyValue)
                    node.appendChild(newPropertyNode)
        return node

method isElementValueTextNodeEqual*(this: NameSpaceRequestParams, nextPackagePropertiesHashMap: HashMap, node: Node): bool {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr("\nComparing the value property in: ") & jstr(nextPackagePropertiesHashMap.toString())) & jstr("\nto node child leaves of node: ")) & jstr(node.getNodeName()), this, "isElementValueTextNodeEqual")
        var propertyValue: string = jCastString(nextPackagePropertiesHashMap.get(DomData.VALUE))
        var valueNode: Node = DomSearchHelper.getNodeNoThrow(DomData.VALUE, node.getChildNodes())
        if (not jIsNil(valueNode)):
            var existingElementNodeTextNodeValue: string = DomNodeHelper.getTextNodeValue(valueNode)
            if jCompareTo(propertyValue, existingElementNodeTextNodeValue) == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    this.logUtilOfNameSpaceRequestParams.putF("Value Node is the same", this, "isElementValueTextNodeEqual")
                return true
        else:
            return true
        return false

method isElementValueTextNodeUnique*(this: NameSpaceRequestParams, nextPackagePropertiesHashMap: HashMap, elementNodeVector: BasicArrayList): int32 {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr("\nComparing Properties of: ") & jstr(elementNodeVector.size())) & jstr(" Nodes"), this, "isElementValueTextNodeUnique")
        let size: int32 = elementNodeVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var existingElementNode: Node = Node(JObject(elementNodeVector.get(index)))
                if this.isElementValueTextNodeEqual(nextPackagePropertiesHashMap, existingElementNode):
                    return index
        return -1

method addChildren*(this: NameSpaceRequestParams, document: Document, rootNode: Node, nameSpaceRequestParam: NameSpaceRequestParam): Document {.base, discardable.} =
        var node: Node = rootNode
        let packageVector: BasicArrayList = nameSpaceRequestParam.getPackages()
        let size: int32 = packageVector.size()
        block:
            var index: int32 = 1
            while index < size:
                defer: index = index +% 1
                var nextPackageName: string = jCastString(packageVector.get(index))
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    this.logUtilOfNameSpaceRequestParams.putF(newStringMaker().append("\nTrying to Add Child to Node: ").append(node.getNodeName()).append("\nwith new PackageName: ").append(nextPackageName).toString(), this, "addChildren")
                var nextPackagePropertiesHashMap: HashMap = nameSpaceRequestParam.getPackageProperties(index)
                var elementNodeVector: BasicArrayList = DomSearchHelper.getAllNodesNoThrow(nextPackageName, node.getChildNodes())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr("\nDocument Contains ") & jstr(elementNodeVector.size())) & jstr(" Node(s) With Same Name"), this, "addChildren")
                var isElementValueTextNodeUniqueIndex: int32 = this.isElementValueTextNodeUnique(nextPackagePropertiesHashMap, elementNodeVector)
                if (elementNodeVector.size() == 0 or isElementValueTextNodeUniqueIndex == -1) and (not jEndsWith(nextPackageName, CommonSeps.getInstance().BRACKET_CLOSE)):
                    var nextNode: Node = this.createPackageNode(document, nextPackageName, nextPackagePropertiesHashMap)
                    node.appendChild(nextNode)
                    node = nextNode
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtilOfNameSpaceRequestParams.putF(jstr("\nAppended Package: ") & jstr(node.getNodeName()), this, "addChildren")
                        this.logUtilOfNameSpaceRequestParams.putF(jstr("\nAppended Document Created: ") & jstr(XmlDocumentHelper.toString(document)), this, "addChildren")
                elif jEndsWith(nextPackageName, CommonSeps.getInstance().BRACKET_CLOSE):
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtilOfNameSpaceRequestParams.putF("Package is MultiNode: just append", this, "addChildren")
                    var nextNode: Node = this.createPackageMultiNode(document, nameSpaceRequestParam, nextPackageName, nextPackagePropertiesHashMap)
                    node.appendChild(nextNode)
                    node = nextNode
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtilOfNameSpaceRequestParams.putF(jstr("\nAppended Multinode Element: ") & jstr(XmlDocumentHelper.toString(document)), this, "addChildren")
                else:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtilOfNameSpaceRequestParams.putF("Value Node already exists: Now compare (properties to leaf nodes)", this, "addChildren")
                    var nodeNameDuplicateNode: Node = Node(JObject(elementNodeVector.get(isElementValueTextNodeUniqueIndex)))
                    node = this.addNewProperties(document, nodeNameDuplicateNode, nextPackagePropertiesHashMap)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                        this.logUtilOfNameSpaceRequestParams.putF("\nDuplicate Node Found: Moving to next child ^", this, "addChildre")
        return document

method addNameSpace*(this: NameSpaceRequestParams, key: string, value: string, document: Document): Document {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF(newStringMaker().append("NameSpace key: ").append(key).append(" Value: ").append(value).toString(), this, "addNameSpace")
        let nameSpaceRequestParam: NameSpaceRequestParam = newNameSpaceRequestParam(key, value)
        let packageVector: BasicArrayList = nameSpaceRequestParam.getPackages()
        let size: int32 = packageVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var packageName: string = jCastString(packageVector.get(index))
                var packagePropertiesHashMap: HashMap = nameSpaceRequestParam.getPackageProperties(packageVector.indexOf(packageName))
                var rootNode: Node = this.getRootNode(packageName, packagePropertiesHashMap, document)
                if index < size -% 1:
                    return this.addChildren(document, Node(JObject(rootNode)), nameSpaceRequestParam)
        return document

method toHashMap*(this: NameSpaceRequestParams): HashMap {.discardable.} =
        var document: Document = DomDocumentHelper.create()
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        let keys: Set = this.getMap().keySet()
        let keyArray: JArray[JObject] = keys.toArray()
        let keySize: int32 = keyArray.length
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF(jstr("NameSpace Request Size: ") & jstr(keys.size()), this, "toHashMap")
        block:
            var i: int32 = 0
            while i < keySize:
                defer: i = i +% 1
                var key: string = jCastString(keyArray[i])
                var anyType: JObject = this.getMap().get(key)
                var className: string = jCastString(jClassName(anyType))
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    this.logUtilOfNameSpaceRequestParams.putF(jstr("Request Param Class: ") & jstr(className), this, "toHashMap")
                if (this.getMap().get(key) of JBoxedString):
                    var value: string = jCastString(this.getMap().get(key))
                    if jIndexOf(key, NameSpaceRequestParamData.NAME) < 0:
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                            this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr("Not NameSpace key: ") & jstr(key)) & jstr(" Value: ")) & jstr(value), this, "toHashMap()")
                        hashMap.put(jNewString(key), jNewString(value))
                        discard
                    else:
                        document = this.addNameSpace(jNewString(key), jNewString(value), document)
                elif (this.getMap().get(key) of JArray[string]):
                    var values: JArray[string] = jObjectsToStrings(this.getMap().get(key))
                    if jIndexOf(key, NameSpaceRequestParamData.NAME) < 0:
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                            this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr("Not NameSpace key: ") & jstr(key)) & jstr(" Value: ")) & jstr(values[0]), this, "toHashMap()")
                        hashMap.put(jNewString(key), jNewString(values[0]))
                        discard
                    else:
                        document = this.addNameSpace(jNewString(key), jNewString(values[0]), document)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
            this.logUtilOfNameSpaceRequestParams.putF(jstr(jstr(jstr(jstr(jstr("NameSpaceRequestParams: ") & jstr(this.getMap().toString())) & jstr("\ntoHashMap(): ")) & jstr(hashMap.toString())) & jstr("\nDocument Created: ")) & jstr(XmlDocumentHelper.toString(document)), this, "toHashMap()")
        hashMap.put(NameSpaceRequestParamData.DOCUMENT, document)
        return hashMap

when declared(newNameSpaceRequestParamsHook0):
    newNameSpaceRequestParamsHook0 = proc (): RequestParams = newNameSpaceRequestParams()

when declared(newNameSpaceRequestParamsHook1):
    newNameSpaceRequestParamsHook1 = proc (httpServletRequest: HttpServletRequest): RequestParams = newNameSpaceRequestParams(httpServletRequest)

when declared(newNameSpaceRequestParamsHook1):
    newNameSpaceRequestParamsHook1 = proc (pageContext: PageContext): RequestParams = newNameSpaceRequestParams(pageContext)

