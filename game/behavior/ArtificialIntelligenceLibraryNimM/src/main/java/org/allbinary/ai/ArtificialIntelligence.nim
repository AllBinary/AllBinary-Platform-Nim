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
# package org.allbinary.ai

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/ai/ArtificialIntelligenceInterface as ArtificialIntelligenceInterfaceModule
export ArtificialIntelligenceInterfaceModule

type
    ArtificialIntelligence* = ref object of ArtificialIntelligenceInterface

proc newArtificialIntelligence*(): ArtificialIntelligence
proc initArtificialIntelligence*(this: ArtificialIntelligence)
proc getInstance*(t: typedesc[ArtificialIntelligence]): ArtificialIntelligence {.discardable.}
method processAI*(this: ArtificialIntelligence, layerManager: AllBinaryLayerManager)
method getId*(this: ArtificialIntelligence): int32 {.discardable.}

var ArtificialIntelligence_AI_IDValue: int32
var ArtificialIntelligence_AI_IDSet = false
var ArtificialIntelligence_AI_IDFailed = false
proc AI_ID*(t: typedesc[ArtificialIntelligence]): int32 =
    if not ArtificialIntelligence_AI_IDSet:
        ArtificialIntelligence_AI_IDSet = true
        try:
            ArtificialIntelligence_AI_IDValue = 2
        except JException:
            ArtificialIntelligence_AI_IDFailed = true
            raise
    elif ArtificialIntelligence_AI_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ArtificialIntelligence")
    ArtificialIntelligence_AI_IDValue


var ArtificialIntelligence_instanceValue: ArtificialIntelligence
var ArtificialIntelligence_instanceSet = false
var ArtificialIntelligence_instanceFailed = false
proc instance*(t: typedesc[ArtificialIntelligence]): ArtificialIntelligence =
    if not ArtificialIntelligence_instanceSet:
        ArtificialIntelligence_instanceSet = true
        try:
            ArtificialIntelligence_instanceValue = newArtificialIntelligence()
        except JException:
            ArtificialIntelligence_instanceFailed = true
            raise
    elif ArtificialIntelligence_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ArtificialIntelligence")
    ArtificialIntelligence_instanceValue


proc getInstance*(t: typedesc[ArtificialIntelligence]): ArtificialIntelligence {.discardable.} =
        return ArtificialIntelligence.instance

proc initArtificialIntelligence*(this: ArtificialIntelligence) =
        discard
        discard

proc newArtificialIntelligence*(): ArtificialIntelligence =
    result = jnewNamed(ArtificialIntelligence(), "org.allbinary.ai.ArtificialIntelligence")
    initArtificialIntelligence(result)

method processAI*(this: ArtificialIntelligence, layerManager: AllBinaryLayerManager) =
        discard

method getId*(this: ArtificialIntelligence): int32 {.discardable.} =
        return 1

when defined(jStaticCheck):
    proc jStaticCheckArtificialIntelligence() {.used.} =
        discard ArtificialIntelligence.getInstance()
        discard ArtificialIntelligence.instance


when defined(jClinits):
    proc jclinitArtificialIntelligence*() =
        discard ArtificialIntelligence.instance


