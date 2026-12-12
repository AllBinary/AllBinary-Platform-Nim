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
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssProperty as CssPropertyModule
export CssPropertyModule

type
    CssPropertyView* = ref object of DomNodeInterface
        commonStrings*: CommonStrings
        cssProperty*: CssProperty

proc newCssPropertyView*(name: string): CssPropertyView
proc newCssPropertyView*(node: Node): CssPropertyView
proc newCssPropertyView*(cssProperty: CssProperty): CssPropertyView
proc initCssPropertyView*(this: CssPropertyView, name: string)
proc initCssPropertyView*(this: CssPropertyView, node: Node)
proc initCssPropertyView*(this: CssPropertyView, cssProperty: CssProperty)
method getProperty*(this: CssPropertyView): CssProperty {.base, discardable.}
method toXmlNode*(this: CssPropertyView, document: Document): Node {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsCssPropertyView(this: CssPropertyView) =
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initCssPropertyView*(this: CssPropertyView, name: string) =
        this.initFieldsCssPropertyView()
        this.cssProperty = newCssProperty(name)

proc newCssPropertyView*(name: string): CssPropertyView =
    result = jnewNamed(CssPropertyView(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView")
    initCssPropertyView(result, name)

proc initCssPropertyView*(this: CssPropertyView, node: Node) =
        this.initFieldsCssPropertyView()
        this.cssProperty = newCssProperty(node)

proc newCssPropertyView*(node: Node): CssPropertyView =
    result = jnewNamed(CssPropertyView(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView")
    initCssPropertyView(result, node)

proc initCssPropertyView*(this: CssPropertyView, cssProperty: CssProperty) =
        this.initFieldsCssPropertyView()
        this.cssProperty = cssProperty

proc newCssPropertyView*(cssProperty: CssProperty): CssPropertyView =
    result = jnewNamed(CssPropertyView(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView")
    initCssPropertyView(result, cssProperty)

method getProperty*(this: CssPropertyView): CssProperty {.base, discardable.} =
        return this.cssProperty

method toXmlNode*(this: CssPropertyView, document: Document): Node {.discardable.} =
        return this.cssProperty.toXmlNode(document)

