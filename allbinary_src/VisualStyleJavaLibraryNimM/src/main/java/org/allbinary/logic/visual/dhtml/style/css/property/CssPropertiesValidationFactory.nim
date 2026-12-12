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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule

type
    CssPropertiesValidationFactory* = ref object of JObject

proc newCssPropertiesValidationFactory*(): CssPropertiesValidationFactory
proc initCssPropertiesValidationFactory*(this: CssPropertiesValidationFactory)
proc getInstance*(t: typedesc[CssPropertiesValidationFactory], nodeList: NodeList): BasicArrayList {.discardable.}
proc getInstance*(t: typedesc[CssPropertiesValidationFactory], hashMap: HashMap): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyData as CssPropertyDataModule
export CssPropertyDataModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyValidationFactory as CssPropertyValidationFactoryModule
export CssPropertyValidationFactoryModule


proc initCssPropertiesValidationFactory*(this: CssPropertiesValidationFactory) =
        discard
        discard

proc newCssPropertiesValidationFactory*(): CssPropertiesValidationFactory =
    result = jnewNamed(CssPropertiesValidationFactory(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory")
    initCssPropertiesValidationFactory(result)

proc getInstance*(t: typedesc[CssPropertiesValidationFactory], nodeList: NodeList): BasicArrayList {.discardable.} =
        var propertiesVector: BasicArrayList = newBasicArrayListD()
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var node: Node = nodeList.item(index)
                if node.getNodeName().compareTo(CssPropertyData.getInstance().NAME) == 0:
                    var cssPropertyValidationInterface: ValidationInterface = ValidationInterface(JObject(CssPropertyValidationFactory.getInstance(node)))
                    propertiesVector.add(cssPropertyValidationInterface)
        return propertiesVector

proc getInstance*(t: typedesc[CssPropertiesValidationFactory], hashMap: HashMap): BasicArrayList {.discardable.} =
        var styles: BasicArrayList = newBasicArrayListD()
        return styles

when defined(jStaticCheck):
    proc jStaticCheckCssPropertiesValidationFactory() {.used.} =
        discard CssPropertiesValidationFactory.getInstance(default(NodeList))
        discard CssPropertiesValidationFactory.getInstance(default(HashMap))


