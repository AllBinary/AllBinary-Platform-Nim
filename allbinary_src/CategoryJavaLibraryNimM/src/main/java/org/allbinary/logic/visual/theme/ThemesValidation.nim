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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/control/validate/Validation as ValidationModule
export ValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    ThemesValidation* = ref object of Validation
        themeVector*: BasicArrayList

converter jAsDomNodeInterface*(value: ThemesValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newThemesValidation*(): ThemesValidation
proc newThemesValidation*(node: Node): ThemesValidation
proc newThemesValidation*(hashMap: HashMap): ThemesValidation
proc initThemesValidation*(this: ThemesValidation)
proc initThemesValidation*(this: ThemesValidation, node: Node)
proc initThemesValidation*(this: ThemesValidation, hashMap: HashMap)
method isValid*(this: ThemesValidation): bool {.discardable.}
method validationInfo*(this: ThemesValidation): string {.discardable.}
method toValidationInfoDoc*(this: ThemesValidation): Document {.discardable.}
method toValidationInfoNode*(this: ThemesValidation, document: Document): Node {.discardable.}
method toXmlNode*(this: ThemesValidation, document: Document): Node {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/visual/theme/ThemesData as ThemesDataModule
export ThemesDataModule


# Java field initializers run after the base initializer
proc initFieldsThemesValidation(this: ThemesValidation) =
    
    discard

proc initThemesValidation*(this: ThemesValidation) =
        initValidation(this)
        this.initFieldsThemesValidation()
        this.themeVector = newBasicArrayListD()

proc newThemesValidation*(): ThemesValidation =
    result = jnewNamed(ThemesValidation(), "org.allbinary.logic.visual.theme.ThemesValidation")
    initThemesValidation(result)

proc initThemesValidation*(this: ThemesValidation, node: Node) =
        initValidation(this)
        this.initFieldsThemesValidation()
        discard

proc newThemesValidation*(node: Node): ThemesValidation =
    result = jnewNamed(ThemesValidation(), "org.allbinary.logic.visual.theme.ThemesValidation")
    initThemesValidation(result, node)

proc initThemesValidation*(this: ThemesValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsThemesValidation()
        discard

proc newThemesValidation*(hashMap: HashMap): ThemesValidation =
    result = jnewNamed(ThemesValidation(), "org.allbinary.logic.visual.theme.ThemesValidation")
    initThemesValidation(result, hashMap)

method isValid*(this: ThemesValidation): bool {.discardable.} =
        return true

method validationInfo*(this: ThemesValidation): string {.discardable.} =
        return ""

method toValidationInfoDoc*(this: ThemesValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: ThemesValidation, document: Document): Node {.discardable.} =
        return nil

method toXmlNode*(this: ThemesValidation, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(ThemesData.getInstance().NAME)
        var size: int32 = this.themeVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var themeDomNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.themeVector.get(i)))
                node.appendChild(themeDomNodeInterface.toXmlNode(document))
        return node

when declared(newThemesValidationHook0):
    newThemesValidationHook0 = proc (): Validation = newThemesValidation()

when declared(newThemesValidationHook1):
    newThemesValidationHook1 = proc (node: Node): Validation = newThemesValidation(node)

when declared(newThemesValidationHook1):
    newThemesValidationHook1 = proc (hashMap: HashMap): Validation = newThemesValidation(hashMap)

