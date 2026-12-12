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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/template/customizer/includes/style/css/template/retail/CssStyleValidation as CssStyleValidationModule
export CssStyleValidationModule

type
    EditCssStyleValidation* = ref object of CssStyleValidation

converter jAsValidationInterface*(value: EditCssStyleValidation): ValidationInterface = cast[ValidationInterface](value)
converter jAsDomNodeInterface*(value: EditCssStyleValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newEditCssStyleValidation*(): EditCssStyleValidation
proc newEditCssStyleValidation*(document: Document): EditCssStyleValidation
proc newEditCssStyleValidation*(hashMap: HashMap): EditCssStyleValidation
proc initEditCssStyleValidation*(this: EditCssStyleValidation)
proc initEditCssStyleValidation*(this: EditCssStyleValidation, document: Document)
proc initEditCssStyleValidation*(this: EditCssStyleValidation, hashMap: HashMap)
method isValid*(this: EditCssStyleValidation): bool {.discardable.}
method validationInfo*(this: EditCssStyleValidation): string {.discardable.}
method toValidationInfoDoc*(this: EditCssStyleValidation): Document {.discardable.}
method toValidationInfoNode*(this: EditCssStyleValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: EditCssStyleValidation, document: Document): Node {.discardable.}

import org/allbinary/logic/visual/dhtml/style/StyleData as StyleDataModule
export StyleDataModule
import org/allbinary/logic/visual/dhtml/style/StylesData as StylesDataModule
export StylesDataModule
import org/allbinary/logic/visual/dhtml/style/color/ColorsView as ColorsViewModule
export ColorsViewModule


proc initEditCssStyleValidation*(this: EditCssStyleValidation) =
        initCssStyleValidation(this)
        discard
        discard

proc newEditCssStyleValidation*(): EditCssStyleValidation =
    result = jnewNamed(EditCssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation")
    initEditCssStyleValidation(result)

proc initEditCssStyleValidation*(this: EditCssStyleValidation, document: Document) =
        initCssStyleValidation(this, document)

proc newEditCssStyleValidation*(document: Document): EditCssStyleValidation =
    result = jnewNamed(EditCssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation")
    initEditCssStyleValidation(result, document)

proc initEditCssStyleValidation*(this: EditCssStyleValidation, hashMap: HashMap) =
        initCssStyleValidation(this, hashMap)

proc newEditCssStyleValidation*(hashMap: HashMap): EditCssStyleValidation =
    result = jnewNamed(EditCssStyleValidation(), "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation")
    initEditCssStyleValidation(result, hashMap)

method isValid*(this: EditCssStyleValidation): bool {.discardable.} =
        return procCall(CssStyleValidation(this).isValid())

method validationInfo*(this: EditCssStyleValidation): string {.discardable.} =
        return procCall(CssStyleValidation(this).validationInfo())

method toValidationInfoDoc*(this: EditCssStyleValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: EditCssStyleValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: EditCssStyleValidation, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(StylesData.getInstance().NAME)
        var styleNode: Node = document.createElement(StyleData.getInstance().NAME)
        node.appendChild(styleNode)
        styleNode.appendChild(newColorsView().toXmlNode(document))
        var size: int32 = this.cssStyleElementVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var styleDomNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.cssStyleElementVector.get(i)))
                styleNode.appendChild(styleDomNodeInterface.toXmlNode(document))
        return node

when declared(newEditCssStyleValidationHook0):
    newEditCssStyleValidationHook0 = proc (): CssStyleValidation = newEditCssStyleValidation()

when declared(newEditCssStyleValidationHook1):
    newEditCssStyleValidationHook1 = proc (document: Document): CssStyleValidation = newEditCssStyleValidation(document)

when declared(newEditCssStyleValidationHook1):
    newEditCssStyleValidationHook1 = proc (hashMap: HashMap): CssStyleValidation = newEditCssStyleValidation(hashMap)

