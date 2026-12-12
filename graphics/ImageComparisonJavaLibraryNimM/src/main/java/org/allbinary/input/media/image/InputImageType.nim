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
# package org.allbinary.input.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    InputImageType* = ref object of JObject
        name*: string
        index*: int32

proc newInputImageType*(name: string, index: int32): InputImageType
proc initInputImageType*(this: InputImageType, name: string, index: int32)
method toString*(this: InputImageType): string {.discardable.}
method getName*(this: InputImageType): string {.base, discardable.}
proc getInstance*(t: typedesc[InputImageType], imageTypeString: string): InputImageType {.discardable.}
proc getAllAsVector*(t: typedesc[InputImageType]): BasicArrayList {.discardable.}
method getIndex*(this: InputImageType): int32 {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule

var InputImageType_hashMapValue: HashMap
var InputImageType_hashMapSet = false
var InputImageType_hashMapFailed = false
proc hashMap*(t: typedesc[InputImageType]): HashMap =
    if not InputImageType_hashMapSet:
        InputImageType_hashMapSet = true
        try:
            InputImageType_hashMapValue = StdUtil.getInstance().createHashMap()
        except JException:
            InputImageType_hashMapFailed = true
            raise
    elif InputImageType_hashMapFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputImageType")
    InputImageType_hashMapValue
proc `hashMap=`*(t: typedesc[InputImageType], value: HashMap) =
    InputImageType_hashMapSet = true
    InputImageType_hashMapValue = value

var InputImageType_TYPE_VECTORValue: BasicArrayList
var InputImageType_TYPE_VECTORSet = false
var InputImageType_TYPE_VECTORFailed = false
proc TYPE_VECTORPrivate*(t: typedesc[InputImageType]): BasicArrayList =
    if not InputImageType_TYPE_VECTORSet:
        InputImageType_TYPE_VECTORSet = true
        try:
            InputImageType_TYPE_VECTORValue = newBasicArrayListD()
        except JException:
            InputImageType_TYPE_VECTORFailed = true
            raise
    elif InputImageType_TYPE_VECTORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputImageType")
    InputImageType_TYPE_VECTORValue

var InputImageType_CAPTUREValue: InputImageType
var InputImageType_CAPTURESet = false
var InputImageType_CAPTUREFailed = false
proc CAPTURE*(t: typedesc[InputImageType]): InputImageType =
    if not InputImageType_CAPTURESet:
        InputImageType_CAPTURESet = true
        try:
            InputImageType_CAPTUREValue = newInputImageType("Capture", 0)
        except JException:
            InputImageType_CAPTUREFailed = true
            raise
    elif InputImageType_CAPTUREFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputImageType")
    InputImageType_CAPTUREValue
proc `CAPTURE=`*(t: typedesc[InputImageType], value: InputImageType) =
    InputImageType_CAPTURESet = true
    InputImageType_CAPTUREValue = value

var InputImageType_COMPARISONValue: InputImageType
var InputImageType_COMPARISONSet = false
var InputImageType_COMPARISONFailed = false
proc COMPARISON*(t: typedesc[InputImageType]): InputImageType =
    if not InputImageType_COMPARISONSet:
        InputImageType_COMPARISONSet = true
        try:
            InputImageType_COMPARISONValue = newInputImageType("Comparison", 1)
        except JException:
            InputImageType_COMPARISONFailed = true
            raise
    elif InputImageType_COMPARISONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputImageType")
    InputImageType_COMPARISONValue
proc `COMPARISON=`*(t: typedesc[InputImageType], value: InputImageType) =
    InputImageType_COMPARISONSet = true
    InputImageType_COMPARISONValue = value

var InputImageType_MOTIONValue: InputImageType
var InputImageType_MOTIONSet = false
var InputImageType_MOTIONFailed = false
proc MOTION*(t: typedesc[InputImageType]): InputImageType =
    if not InputImageType_MOTIONSet:
        InputImageType_MOTIONSet = true
        try:
            InputImageType_MOTIONValue = newInputImageType("Motion", 2)
        except JException:
            InputImageType_MOTIONFailed = true
            raise
    elif InputImageType_MOTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputImageType")
    InputImageType_MOTIONValue
proc `MOTION=`*(t: typedesc[InputImageType], value: InputImageType) =
    InputImageType_MOTIONSet = true
    InputImageType_MOTIONValue = value


# Java field initializers run after the base initializer
proc initFieldsInputImageType(this: InputImageType) =
    
    
    discard

proc initInputImageType*(this: InputImageType, name: string, index: int32) =
        this.initFieldsInputImageType()
        this.name = name
        this.index = index
        InputImageType.TYPE_VECTORPrivate.add(this)
        InputImageType.hashMap.put(this.getName(), this)

proc newInputImageType*(name: string, index: int32): InputImageType =
    result = jnewNamed(InputImageType(), "org.allbinary.input.media.image.InputImageType")
    initInputImageType(result, name, index)

method toString*(this: InputImageType): string {.discardable.} =
        return jstr("ImageType: ") & jstr(this.getName())

method getName*(this: InputImageType): string {.base, discardable.} =
        return this.name

proc getInstance*(t: typedesc[InputImageType], imageTypeString: string): InputImageType {.discardable.} =
        return InputImageType(JObject(InputImageType.hashMap.get(imageTypeString)))

proc getAllAsVector*(t: typedesc[InputImageType]): BasicArrayList {.discardable.} =
        return InputImageType.TYPE_VECTORPrivate

method getIndex*(this: InputImageType): int32 {.base, discardable.} =
        return this.index

when defined(jStaticCheck):
    proc jStaticCheckInputImageType() {.used.} =
        discard InputImageType.getInstance(default(string))
        discard InputImageType.getAllAsVector()
        discard InputImageType.hashMap
        discard InputImageType.TYPE_VECTORPrivate
        discard InputImageType.CAPTURE
        discard InputImageType.COMPARISON
        discard InputImageType.MOTION


when defined(jClinits):
    proc jclinitInputImageType*() =
        discard InputImageType.hashMap
        discard InputImageType.TYPE_VECTORPrivate
        discard InputImageType.CAPTURE
        discard InputImageType.COMPARISON
        discard InputImageType.MOTION


