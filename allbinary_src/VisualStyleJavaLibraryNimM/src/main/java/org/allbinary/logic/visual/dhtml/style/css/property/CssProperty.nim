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
# package org.allbinary.logic.visual.dhtml.style.css.property

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyValues as CssPropertyValuesModule
export CssPropertyValuesModule

type
    CssProperty* = ref object of DomNodeInterface
        logUtil*: LogUtil
        propertyName*: string
        cssPropertyValues*: CssPropertyValues

proc newCssProperty*(name: string): CssProperty
proc newCssProperty*(node: Node): CssProperty
proc initCssProperty*(this: CssProperty, name: string)
proc initCssProperty*(this: CssProperty, node: Node)
method getName*(this: CssProperty): string {.base, discardable.}
method toHashMap*(this: CssProperty): HashMap {.base, discardable.}
method toXmlNode*(this: CssProperty, document: Document): Node {.discardable.}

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
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyData as CssPropertyDataModule
export CssPropertyDataModule


# Java field initializers run after the base initializer
proc initFieldsCssProperty(this: CssProperty) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initCssProperty*(this: CssProperty, name: string) =
        this.initFieldsCssProperty()
        this.propertyName = name
        this.cssPropertyValues = newCssPropertyValues()

proc newCssProperty*(name: string): CssProperty =
    result = jnewNamed(CssProperty(), "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty")
    initCssProperty(result, name)

proc initCssProperty*(this: CssProperty, node: Node) =
        this.initFieldsCssProperty()
        var propertyNode: Node = DomSearchHelper.getNode(DomData.VALUE, node.getChildNodes())
        this.propertyName = DomNodeHelper.getTextNodeValue(propertyNode)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STYLE):
            this.logUtil.putF(jstr("Name: ") & jstr(this.getName()), this, "CssProperty()")
        var propertyValuesNode: Node = DomSearchHelper.getNode(CssPropertyData.getInstance().VALUES, node.getChildNodes())
        this.cssPropertyValues = newCssPropertyValues(propertyValuesNode)

proc newCssProperty*(node: Node): CssProperty =
    result = jnewNamed(CssProperty(), "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty")
    initCssProperty(result, node)

method getName*(this: CssProperty): string {.base, discardable.} =
        return this.propertyName

method toHashMap*(this: CssProperty): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(CssPropertyData.getInstance().NAME, this.propertyName)
        return hashMap

method toXmlNode*(this: CssProperty, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.toHashMap()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("CssView HashMap: ") & jstr(hashMap.toString()), this, "toXmlNode()")
        var node: Node = ModDomHelper.createNameValueNodes(document, CssPropertyData.getInstance().NAME, this.propertyName)
        node.appendChild(this.cssPropertyValues.toXmlNode(document))
        return node

