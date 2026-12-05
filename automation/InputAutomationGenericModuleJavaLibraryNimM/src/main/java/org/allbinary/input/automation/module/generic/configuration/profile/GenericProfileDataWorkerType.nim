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
# package org.allbinary.input.automation.module.generic.configuration.profile

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerTypeInterface as GenericProfileDataWorkerTypeInterfaceModule
export GenericProfileDataWorkerTypeInterfaceModule

type
    GenericProfileDataWorkerType* = ref object of GenericProfileDataWorkerTypeInterface
        name*: string

proc newGenericProfileDataWorkerType*(name: string): GenericProfileDataWorkerType
proc initGenericProfileDataWorkerType*(this: GenericProfileDataWorkerType, name: string)
method getName*(this: GenericProfileDataWorkerType): string {.discardable.}
method setName*(this: GenericProfileDataWorkerType, name: string)
method toXmlNode*(this: GenericProfileDataWorkerType, document: Document): Node {.discardable.}
method toString*(this: GenericProfileDataWorkerType): string {.discardable.}
proc getInstance*(t: typedesc[GenericProfileDataWorkerType], node: Node): GenericProfileDataWorkerType {.discardable.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/input/media/image/InputImageType as InputImageTypeModule
export InputImageTypeModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/input/automation/module/generic/configuration/profile/SavedCaptureGenericProfileDataWorkerType as SavedCaptureGenericProfileDataWorkerTypeModule
export SavedCaptureGenericProfileDataWorkerTypeModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerData as GenericProfileDataWorkerDataModule
export GenericProfileDataWorkerDataModule

var GenericProfileDataWorkerType_hashMapValue: HashMap
var GenericProfileDataWorkerType_hashMapSet = false
proc hashMap*(t: typedesc[GenericProfileDataWorkerType]): HashMap =
    if not GenericProfileDataWorkerType_hashMapSet:
        GenericProfileDataWorkerType_hashMapSet = true
        GenericProfileDataWorkerType_hashMapValue = StdUtil.getInstance().createHashMap()
    GenericProfileDataWorkerType_hashMapValue
proc `hashMap=`*(t: typedesc[GenericProfileDataWorkerType], value: HashMap) =
    GenericProfileDataWorkerType_hashMapSet = true
    GenericProfileDataWorkerType_hashMapValue = value

var GenericProfileDataWorkerType_SAVED_CAPTUREValue: GenericProfileDataWorkerType
var GenericProfileDataWorkerType_SAVED_CAPTURESet = false
proc SAVED_CAPTURE*(t: typedesc[GenericProfileDataWorkerType]): GenericProfileDataWorkerType =
    if not GenericProfileDataWorkerType_SAVED_CAPTURESet:
        GenericProfileDataWorkerType_SAVED_CAPTURESet = true
        GenericProfileDataWorkerType_SAVED_CAPTUREValue = SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE
    GenericProfileDataWorkerType_SAVED_CAPTUREValue
proc `SAVED_CAPTURE=`*(t: typedesc[GenericProfileDataWorkerType], value: GenericProfileDataWorkerType) =
    GenericProfileDataWorkerType_SAVED_CAPTURESet = true
    GenericProfileDataWorkerType_SAVED_CAPTUREValue = value

var GenericProfileDataWorkerType_SCREEN_CAPTUREValue: GenericProfileDataWorkerType
var GenericProfileDataWorkerType_SCREEN_CAPTURESet = false
proc SCREEN_CAPTURE*(t: typedesc[GenericProfileDataWorkerType]): GenericProfileDataWorkerType =
    if not GenericProfileDataWorkerType_SCREEN_CAPTURESet:
        GenericProfileDataWorkerType_SCREEN_CAPTURESet = true
        GenericProfileDataWorkerType_SCREEN_CAPTUREValue = newGenericProfileDataWorkerType(jstr("Screen ") & jstr(InputImageType.CAPTURE.getName()))
    GenericProfileDataWorkerType_SCREEN_CAPTUREValue
proc `SCREEN_CAPTURE=`*(t: typedesc[GenericProfileDataWorkerType], value: GenericProfileDataWorkerType) =
    GenericProfileDataWorkerType_SCREEN_CAPTURESet = true
    GenericProfileDataWorkerType_SCREEN_CAPTUREValue = value

var GenericProfileDataWorkerType_COMPARISONValue: GenericProfileDataWorkerType
var GenericProfileDataWorkerType_COMPARISONSet = false
proc COMPARISON*(t: typedesc[GenericProfileDataWorkerType]): GenericProfileDataWorkerType =
    if not GenericProfileDataWorkerType_COMPARISONSet:
        GenericProfileDataWorkerType_COMPARISONSet = true
        GenericProfileDataWorkerType_COMPARISONValue = newGenericProfileDataWorkerType(InputImageType.COMPARISON.getName())
    GenericProfileDataWorkerType_COMPARISONValue
proc `COMPARISON=`*(t: typedesc[GenericProfileDataWorkerType], value: GenericProfileDataWorkerType) =
    GenericProfileDataWorkerType_COMPARISONSet = true
    GenericProfileDataWorkerType_COMPARISONValue = value

var GenericProfileDataWorkerType_MOTIONValue: GenericProfileDataWorkerType
var GenericProfileDataWorkerType_MOTIONSet = false
proc MOTION*(t: typedesc[GenericProfileDataWorkerType]): GenericProfileDataWorkerType =
    if not GenericProfileDataWorkerType_MOTIONSet:
        GenericProfileDataWorkerType_MOTIONSet = true
        GenericProfileDataWorkerType_MOTIONValue = newGenericProfileDataWorkerType(InputImageType.MOTION.getName())
    GenericProfileDataWorkerType_MOTIONValue
proc `MOTION=`*(t: typedesc[GenericProfileDataWorkerType], value: GenericProfileDataWorkerType) =
    GenericProfileDataWorkerType_MOTIONSet = true
    GenericProfileDataWorkerType_MOTIONValue = value


# Java field initializers run after the base initializer
proc initFieldsGenericProfileDataWorkerType(this: GenericProfileDataWorkerType) =
    this.name = ""
    discard

proc initGenericProfileDataWorkerType*(this: GenericProfileDataWorkerType, name: string) =
        this.initFieldsGenericProfileDataWorkerType()
        this.setName(name)
        GenericProfileDataWorkerType.hashMap.put(this.getName(), this)

proc newGenericProfileDataWorkerType*(name: string): GenericProfileDataWorkerType =
    result = GenericProfileDataWorkerType()
    initGenericProfileDataWorkerType(result, name)

method getName*(this: GenericProfileDataWorkerType): string {.discardable.} =
        return this.name

method setName*(this: GenericProfileDataWorkerType, name: string) =
        this.name = name

method toXmlNode*(this: GenericProfileDataWorkerType, document: Document): Node {.discardable.} =
        var node: Node = ModDomHelper.createTextNode(document, GenericProfileDataWorkerData.NAME, this.name)
        return node

method toString*(this: GenericProfileDataWorkerType): string {.discardable.} =
        return jstr("GenericProfileDataWorkerType: ") & jstr(this.getName())

proc getInstance*(t: typedesc[GenericProfileDataWorkerType], node: Node): GenericProfileDataWorkerType {.discardable.} =
        var name: string = DomNodeHelper.getTextNodeValue(node)
        return GenericProfileDataWorkerType(JObject(GenericProfileDataWorkerType.hashMap.get(name)))

when defined(jStaticCheck):
    proc jStaticCheckGenericProfileDataWorkerType() {.used.} =
        discard GenericProfileDataWorkerType.getInstance(default(Node))
        discard GenericProfileDataWorkerType.hashMap
        discard GenericProfileDataWorkerType.SAVED_CAPTURE
        discard GenericProfileDataWorkerType.SCREEN_CAPTURE
        discard GenericProfileDataWorkerType.COMPARISON
        discard GenericProfileDataWorkerType.MOTION


