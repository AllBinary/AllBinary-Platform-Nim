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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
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
    TitleView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        title*: string

proc newTitleView*(): TitleView
proc newTitleView*(node: Node): TitleView
proc newTitleView*(hashMap: HashMap): TitleView
proc initTitleView*(this: TitleView)
proc initTitleView*(this: TitleView, node: Node)
proc initTitleView*(this: TitleView, hashMap: HashMap)
method getTitle*(this: TitleView): string {.base, discardable.}
method getFormData*(this: TitleView, hashMap: HashMap) {.base.}
method toHashMap*(this: TitleView): HashMap {.base, discardable.}
method toXmlNode*(this: TitleView, document: Document): Node {.discardable.}

var TitleView_NAMEValue: string
var TitleView_NAMESet = false
var TitleView_NAMEFailed = false
proc NAME*(t: typedesc[TitleView]): string =
    if not TitleView_NAMESet:
        TitleView_NAMESet = true
        try:
            TitleView_NAMEValue = "None"
        except JException:
            TitleView_NAMEFailed = true
            raise
    elif TitleView_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TitleView")
    TitleView_NAMEValue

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
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule


# Java field initializers run after the base initializer
proc initFieldsTitleView(this: TitleView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initTitleView*(this: TitleView) =
        this.initFieldsTitleView()
        this.title = TitleView.NAME

proc newTitleView*(): TitleView =
    result = jnewNamed(TitleView(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView")
    initTitleView(result)

proc initTitleView*(this: TitleView, node: Node) =
        this.initFieldsTitleView()
        var titleTextNode: Node = DomSearchHelper.getNode(TitleData.getInstance().TEXT, node.getChildNodes())
        var valueNode: Node = DomSearchHelper.getNode(DomData.VALUE, titleTextNode.getChildNodes())
        this.title = DomNodeHelper.getTextNodeValue(valueNode)
        if StringValidationUtil.getInstance().isEmpty(this.title):
            this.title = TitleView.NAME
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Title: ") & jstr(this.getTitle()), this, "Consructor()")

proc newTitleView*(node: Node): TitleView =
    result = jnewNamed(TitleView(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView")
    initTitleView(result, node)

proc initTitleView*(this: TitleView, hashMap: HashMap) =
        this.initFieldsTitleView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, this.commonStrings.CONSTRUCTOR)
        this.getFormData(hashMap)

proc newTitleView*(hashMap: HashMap): TitleView =
    result = jnewNamed(TitleView(), "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView")
    initTitleView(result, hashMap)

method getTitle*(this: TitleView): string {.base, discardable.} =
        return this.title

method getFormData*(this: TitleView, hashMap: HashMap) {.base.} =
        this.title = jCastString(hashMap.get(TitleData.getInstance().TEXT))
        if StringValidationUtil.getInstance().isEmpty(this.title):
            this.title = TitleView.NAME

method toHashMap*(this: TitleView): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(TitleData.getInstance().TEXT, this.getTitle())
        return hashMap

method toXmlNode*(this: TitleView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.toHashMap()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("TitleView HashMap: ") & jstr(hashMap.toString()), this, "toXmlNode()")
        return ModDomHelper.createNameValueNodes(document, TitleData.getInstance().NAME, hashMap)

