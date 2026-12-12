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
# package org.allbinary.logic.communication.http

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    AcceptableResponseUtil* = ref object of JObject
        candidateVector*: BasicArrayList
        tagNameVector*: BasicArrayList

proc newAcceptableResponseUtil*(): AcceptableResponseUtil
proc getInstance*(t: typedesc[AcceptableResponseUtil]): AcceptableResponseUtil {.discardable.}
method get*(this: AcceptableResponseUtil, index: int32): string {.base, discardable.}
method getTagName*(this: AcceptableResponseUtil, index: int32): string {.base, discardable.}
method size*(this: AcceptableResponseUtil): int32 {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/logic/communication/http/AcceptableResponseFactory as AcceptableResponseFactoryModule
export AcceptableResponseFactoryModule

var AcceptableResponseUtil_instanceValue: AcceptableResponseUtil
var AcceptableResponseUtil_instanceSet = false
var AcceptableResponseUtil_instanceFailed = false
proc instance*(t: typedesc[AcceptableResponseUtil]): AcceptableResponseUtil =
    when defined(jClinits):
        if jStaticBlockFailed("AcceptableResponseUtil"):
            raise newJException("NoClassDefFoundError", "Could not initialize class AcceptableResponseUtil")
    if not AcceptableResponseUtil_instanceSet:
        AcceptableResponseUtil_instanceSet = true
        try:
            AcceptableResponseUtil_instanceValue = newAcceptableResponseUtil()
        except JException:
            AcceptableResponseUtil_instanceFailed = true
            raise
    elif AcceptableResponseUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AcceptableResponseUtil")
    AcceptableResponseUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAcceptableResponseUtil(this: AcceptableResponseUtil) =
    this.candidateVector = newBasicArrayListD()
    this.tagNameVector = newBasicArrayListD()
    discard

proc initAcceptableResponseUtil*(this: AcceptableResponseUtil) =
    this.initFieldsAcceptableResponseUtil()

proc newAcceptableResponseUtil*(): AcceptableResponseUtil =
    result = jnewNamed(AcceptableResponseUtil(), "org.allbinary.logic.communication.http.AcceptableResponseUtil")
    initAcceptableResponseUtil(result)

proc getInstance*(t: typedesc[AcceptableResponseUtil]): AcceptableResponseUtil {.discardable.} =
        return AcceptableResponseUtil.instance

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerAcceptableResponseUtil() =
        TsUtil.getInstance().hashCode(AcceptableResponseFactory.getInstance().HTML)
jStaticBlock("AcceptableResponseUtil"):
    staticInitializerAcceptableResponseUtil()


method get*(this: AcceptableResponseUtil, index: int32): string {.base, discardable.} =
        return jCastString(this.candidateVector.get(index))

method getTagName*(this: AcceptableResponseUtil, index: int32): string {.base, discardable.} =
        return jCastString(this.tagNameVector.get(index))

method size*(this: AcceptableResponseUtil): int32 {.base, discardable.} =
        return this.candidateVector.size()

when defined(jStaticCheck):
    proc jStaticCheckAcceptableResponseUtil() {.used.} =
        discard AcceptableResponseUtil.getInstance()
        discard AcceptableResponseUtil.instance


when defined(jClinits):
    proc jclinitAcceptableResponseUtil*() =
        discard AcceptableResponseUtil.instance


