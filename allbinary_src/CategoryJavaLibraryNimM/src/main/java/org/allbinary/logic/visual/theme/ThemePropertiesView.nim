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
# package org.allbinary.logic.visual.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/theme/ThemeInterface as ThemeInterfaceModule
export ThemeInterfaceModule

type
    ThemePropertiesView* = ref object of DomNodeInterface
        themeInterface*: ThemeInterface

proc newThemePropertiesView*(themeInterface: ThemeInterface): ThemePropertiesView
proc initThemePropertiesView*(this: ThemePropertiesView, themeInterface: ThemeInterface)
method toXmlNode*(this: ThemePropertiesView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/visual/theme/ThemeData as ThemeDataModule
export ThemeDataModule


# Java field initializers run after the base initializer
proc initFieldsThemePropertiesView(this: ThemePropertiesView) =
    
    discard

proc initThemePropertiesView*(this: ThemePropertiesView, themeInterface: ThemeInterface) =
        this.initFieldsThemePropertiesView()
        this.themeInterface = themeInterface

proc newThemePropertiesView*(themeInterface: ThemeInterface): ThemePropertiesView =
    result = jnewNamed(ThemePropertiesView(), "org.allbinary.logic.visual.theme.ThemePropertiesView")
    initThemePropertiesView(result, themeInterface)

method toXmlNode*(this: ThemePropertiesView, document: Document): Node {.discardable.} =
        var node: Node = ModDomHelper.createNameValueNodes(document, ThemeData.getInstance().NAME, this.themeInterface.toHashMap())
        return node

