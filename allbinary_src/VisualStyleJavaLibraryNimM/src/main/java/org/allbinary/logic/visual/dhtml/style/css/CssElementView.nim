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
# package org.allbinary.logic.visual.dhtml.style.css

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    CssElementView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        TITLE*: string
        DESCRIPTION*: string
        value*: string
        title*: string
        description*: string
        cssElementVector*: BasicArrayList
        cssPropertyVector*: BasicArrayList

proc newCssElementView*(): CssElementView
proc newCssElementView*(node: Node): CssElementView
proc initCssElementView*(this: CssElementView)
proc initCssElementView*(this: CssElementView, node: Node)
method getValue*(this: CssElementView): string {.base, discardable.}
method toHashMap*(this: CssElementView): HashMap {.base, discardable.}
method toXmlNode*(this: CssElementView, document: Document): Node {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomData as DomDataModule
export DomDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertiesValidationFactory as CssPropertiesValidationFactoryModule
export CssPropertiesValidationFactoryModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/dhtml/style/css/CssElementData as CssElementDataModule
export CssElementDataModule
import org/allbinary/logic/visual/dhtml/style/css/CssElementsValidationFactory as CssElementsValidationFactoryModule
export CssElementsValidationFactoryModule


# Java field initializers run after the base initializer
proc initFieldsCssElementView(this: CssElementView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.TITLE = "title"
    this.DESCRIPTION = "description"
    
    
    
    
    
    discard

proc initCssElementView*(this: CssElementView) =
        this.initFieldsCssElementView()
        this.cssPropertyVector = newBasicArrayListD()
        let stringUtil: StringUtil = StringUtil.getInstance()
        this.title = stringUtil.EMPTY_STRING
        this.description = stringUtil.EMPTY_STRING
        this.value = stringUtil.EMPTY_STRING

proc newCssElementView*(): CssElementView =
    result = jnewNamed(CssElementView(), "org.allbinary.logic.visual.dhtml.style.css.CssElementView")
    initCssElementView(result)

proc initCssElementView*(this: CssElementView, node: Node) =
        this.initFieldsCssElementView()
        try:
            let valueNode: Node = DomSearchHelper.getNode(DomData.VALUE, node.getChildNodes())
            this.value = DomNodeHelper.getTextNodeValue(valueNode)
            let titleValueNode: Node = DomSearchHelper.getNodeNoThrow(this.TITLE, node.getChildNodes())
            if (not jIsNil(titleValueNode)):
                this.title = DomNodeHelper.getTextNodeValue(titleValueNode)
                discard
            else:
                let stringUtil: StringUtil = StringUtil.getInstance()
                this.title = stringUtil.EMPTY_STRING
            let descriptionValueNode: Node = DomSearchHelper.getNodeNoThrow(this.DESCRIPTION, node.getChildNodes())
            if (not jIsNil(descriptionValueNode)):
                this.description = DomNodeHelper.getTextNodeValue(descriptionValueNode)
                discard
            else:
                this.description = StringUtil.getInstance().EMPTY_STRING
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(newStringMaker().append("Value: ").append(this.value).append("\nTitle: ").append(this.title).append("\nDescription: ").append(this.description).toString(), this, this.commonStrings.CONSTRUCTOR)
            var cssElementStyleNodeVector: BasicArrayList = DomSearchHelper.getAllNodes(CssElementData.getInstance().NAME, node.getChildNodes())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Child Css Elements: ") & jstr(cssElementStyleNodeVector.size()), this, "CssElementView()")
            this.cssElementVector = CssElementsValidationFactory.getInstance(cssElementStyleNodeVector)
            let nodeList: NodeList = node.getChildNodes()
            this.cssPropertyVector = CssPropertiesValidationFactory.getInstance(nodeList)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(newStringMaker().append("Value: ").append(this.value).append("\nTitle: ").append(this.title).append("\nDescription: ").append(this.description).toString(), this, this.commonStrings.CONSTRUCTOR, e)
            raise newJException("Exception", "CssElementView")

proc newCssElementView*(node: Node): CssElementView =
    result = jnewNamed(CssElementView(), "org.allbinary.logic.visual.dhtml.style.css.CssElementView")
    initCssElementView(result, node)

method getValue*(this: CssElementView): string {.base, discardable.} =
        return this.value

method toHashMap*(this: CssElementView): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(DomData.VALUE, this.value)
        hashMap.put(this.TITLE, this.title)
        hashMap.put(this.DESCRIPTION, this.description)
        return hashMap

method toXmlNode*(this: CssElementView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.toHashMap()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("CssView HashMap: ") & jstr(hashMap.toString()), this, "toXmlNode")
        var node: Node = ModDomHelper.createNodeWithValueNodes(document, CssElementData.getInstance().NAME, hashMap)
        let size: int32 = this.cssPropertyVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var cssPropertyDomNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.cssPropertyVector.get(index)))
                node.appendChild(cssPropertyDomNodeInterface.toXmlNode(document))
        let size2: int32 = this.cssElementVector.size()
        block:
            var index: int32 = 0
            while index < size2:
                defer: index = index +% 1
                var cssElementDomNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.cssElementVector.get(index)))
                node.appendChild(cssElementDomNodeInterface.toXmlNode(document))
        return node

