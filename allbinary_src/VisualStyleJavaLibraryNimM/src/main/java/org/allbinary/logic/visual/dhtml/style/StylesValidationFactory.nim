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
# package org.allbinary.logic.visual.dhtml.style

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    StylesValidationFactory* = ref object of JObject
        logUtil*: LogUtil

proc newStylesValidationFactory*(): StylesValidationFactory
proc initStylesValidationFactory*(this: StylesValidationFactory)
proc getInstance*(t: typedesc[StylesValidationFactory]): StylesValidationFactory {.discardable.}
method getInstance*(this: StylesValidationFactory, document: Document): BasicArrayList {.base, discardable.}
proc getInstance*(t: typedesc[StylesValidationFactory], hashMap: HashMap): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/communication/http/request/NameSpaceRequestParamData as NameSpaceRequestParamDataModule
export NameSpaceRequestParamDataModule
import org/allbinary/logic/visual/dhtml/style/css/CssElementData as CssElementDataModule
export CssElementDataModule
import org/allbinary/logic/visual/dhtml/style/css/CssElementsValidationFactory as CssElementsValidationFactoryModule
export CssElementsValidationFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/dhtml/style/StylesData as StylesDataModule
export StylesDataModule
import org/allbinary/logic/visual/dhtml/style/StyleData as StyleDataModule
export StyleDataModule

var StylesValidationFactory_instanceValue: StylesValidationFactory
var StylesValidationFactory_instanceSet = false
var StylesValidationFactory_instanceFailed = false
proc instance*(t: typedesc[StylesValidationFactory]): StylesValidationFactory =
    if not StylesValidationFactory_instanceSet:
        StylesValidationFactory_instanceSet = true
        try:
            StylesValidationFactory_instanceValue = newStylesValidationFactory()
        except JException:
            StylesValidationFactory_instanceFailed = true
            raise
    elif StylesValidationFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StylesValidationFactory")
    StylesValidationFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStylesValidationFactory(this: StylesValidationFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[StylesValidationFactory]): StylesValidationFactory {.discardable.} =
        return StylesValidationFactory.instance

proc initStylesValidationFactory*(this: StylesValidationFactory) =
        this.initFieldsStylesValidationFactory()
        discard

proc newStylesValidationFactory*(): StylesValidationFactory =
    result = jnewNamed(StylesValidationFactory(), "org.allbinary.logic.visual.dhtml.style.StylesValidationFactory")
    initStylesValidationFactory(result)

method getInstance*(this: StylesValidationFactory, document: Document): BasicArrayList {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        var nodeList: NodeList = document.getElementsByTagName(StylesData.getInstance().NAME)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Style Present: ") & jstr(XmlDocumentHelper.toString(document)), this, commonStrings.GET_INSTANCE)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Styles Present: ") & jstr(nodeList.getLength()), this, commonStrings.GET_INSTANCE)
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var stylesNode: Node = nodeList.item(index)
                var styleNodeList: BasicArrayList = DomSearchHelper.getAllNodes(StyleData.getInstance().NAME, stylesNode.getChildNodes())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtil.putF(jstr("Number Of Style Nodes Present: ") & jstr(styleNodeList.size()), this, commonStrings.GET_INSTANCE)
                block:
                    var styleNodesIndex: int32 = 0
                    while styleNodesIndex < styleNodeList.size():
                        defer: styleNodesIndex = styleNodesIndex +% 1
                        var styleNode: Node = Node(JObject(styleNodeList.get(styleNodesIndex)))
                        var cssElementStyleNodeList: BasicArrayList = DomSearchHelper.getAllNodes(CssElementData.getInstance().NAME, styleNode.getChildNodes())
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                            this.logUtil.putF(jstr("Number Of Element Nodes Present: ") & jstr(cssElementStyleNodeList.size()), this, commonStrings.GET_INSTANCE)
                        return CssElementsValidationFactory.getInstance(cssElementStyleNodeList)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF("No Style Present", this, commonStrings.GET_INSTANCE)
        return newBasicArrayListD()

proc getInstance*(t: typedesc[StylesValidationFactory], hashMap: HashMap): BasicArrayList {.discardable.} =
        var stylesDocument: Document = Document(JObject(hashMap.get(NameSpaceRequestParamData.DOCUMENT)))
        return StylesValidationFactory.getInstance().getInstance(stylesDocument)

when defined(jStaticCheck):
    proc jStaticCheckStylesValidationFactory() {.used.} =
        discard StylesValidationFactory.getInstance()
        discard StylesValidationFactory.getInstance(default(HashMap))
        discard StylesValidationFactory.instance


when defined(jClinits):
    proc jclinitStylesValidationFactory*() =
        discard StylesValidationFactory.instance


