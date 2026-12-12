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
# package org.allbinary.logic.visual.dhtml.style.css.property.font

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyView as CssPropertyViewModule
export CssPropertyViewModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    FontFamilyView* = ref object of CssPropertyView

proc newFontFamilyView*(): FontFamilyView
proc newFontFamilyView*(node: Node): FontFamilyView
proc initFontFamilyView*(this: FontFamilyView)
proc initFontFamilyView*(this: FontFamilyView, node: Node)

import org/allbinary/logic/visual/dhtml/style/css/property/CssProperty as CssPropertyModule
export CssPropertyModule
import org/allbinary/logic/visual/dhtml/style/css/property/font/FontFamilyData as FontFamilyDataModule
export FontFamilyDataModule


proc initFontFamilyView*(this: FontFamilyView) =
        initCssPropertyView(this, newCssProperty(FontFamilyData.getInstance().VALUE))

proc newFontFamilyView*(): FontFamilyView =
    result = jnewNamed(FontFamilyView(), "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyView")
    initFontFamilyView(result)

proc initFontFamilyView*(this: FontFamilyView, node: Node) =
        initCssPropertyView(this, newCssProperty(node))

proc newFontFamilyView*(node: Node): FontFamilyView =
    result = jnewNamed(FontFamilyView(), "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyView")
    initFontFamilyView(result, node)

when declared(newFontFamilyViewHook0):
    newFontFamilyViewHook0 = proc (): CssPropertyView = newFontFamilyView()

when declared(newFontFamilyViewHook1):
    newFontFamilyViewHook1 = proc (node: Node): CssPropertyView = newFontFamilyView(node)

