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

type
    CssElementsValidationFactory* = ref object of JObject

proc newCssElementsValidationFactory*(): CssElementsValidationFactory
proc initCssElementsValidationFactory*(this: CssElementsValidationFactory)
proc getInstance*(t: typedesc[CssElementsValidationFactory], cssElementStyleNodeList: BasicArrayList): BasicArrayList {.discardable.}
proc getInstance*(t: typedesc[CssElementsValidationFactory], hashMap: HashMap): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/dhtml/style/css/CssElementValidationFactory as CssElementValidationFactoryModule
export CssElementValidationFactoryModule


proc initCssElementsValidationFactory*(this: CssElementsValidationFactory) =
        discard
        discard

proc newCssElementsValidationFactory*(): CssElementsValidationFactory =
    result = jnewNamed(CssElementsValidationFactory(), "org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory")
    initCssElementsValidationFactory(result)

proc getInstance*(t: typedesc[CssElementsValidationFactory], cssElementStyleNodeList: BasicArrayList): BasicArrayList {.discardable.} =
        let styles: BasicArrayList = newBasicArrayListD()
        let size: int32 = cssElementStyleNodeList.size()
        var cssElementStyleNode: Node = nil
        var cssValidationInterface: ValidationInterface = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                cssElementStyleNode = Node(JObject(cssElementStyleNodeList.get(index)))
                cssValidationInterface = ValidationInterface(JObject(CssElementValidationFactory.getInstance(cssElementStyleNode)))
                styles.add(cssValidationInterface)
        return styles

proc getInstance*(t: typedesc[CssElementsValidationFactory], hashMap: HashMap): BasicArrayList {.discardable.} =
        let styles: BasicArrayList = newBasicArrayListD()
        return styles

when defined(jStaticCheck):
    proc jStaticCheckCssElementsValidationFactory() {.used.} =
        discard CssElementsValidationFactory.getInstance(default(BasicArrayList))
        discard CssElementsValidationFactory.getInstance(default(HashMap))


