#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    LayerCaptionResources* = ref object of JObject
        RESOURCE*: string

proc newLayerCaptionResources*(): LayerCaptionResources
proc initLayerCaptionResources*(this: LayerCaptionResources)
proc getInstance*(t: typedesc[LayerCaptionResources]): LayerCaptionResources {.discardable.}


var LayerCaptionResources_instanceValue: LayerCaptionResources
var LayerCaptionResources_instanceSet = false
var LayerCaptionResources_instanceFailed = false
proc instance*(t: typedesc[LayerCaptionResources]): LayerCaptionResources =
    if not LayerCaptionResources_instanceSet:
        LayerCaptionResources_instanceSet = true
        try:
            LayerCaptionResources_instanceValue = newLayerCaptionResources()
        except JException:
            LayerCaptionResources_instanceFailed = true
            raise
    elif LayerCaptionResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LayerCaptionResources")
    LayerCaptionResources_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLayerCaptionResources(this: LayerCaptionResources) =
    this.RESOURCE = "/unit_message_bubbled_box.png"
    discard

proc getInstance*(t: typedesc[LayerCaptionResources]): LayerCaptionResources {.discardable.} =
        return LayerCaptionResources.instance

proc initLayerCaptionResources*(this: LayerCaptionResources) =
        this.initFieldsLayerCaptionResources()
        discard

proc newLayerCaptionResources*(): LayerCaptionResources =
    result = jnewNamed(LayerCaptionResources(), "org.allbinary.game.layer.LayerCaptionResources")
    initLayerCaptionResources(result)

when defined(jStaticCheck):
    proc jStaticCheckLayerCaptionResources() {.used.} =
        discard LayerCaptionResources.getInstance()
        discard LayerCaptionResources.instance


when defined(jClinits):
    proc jclinitLayerCaptionResources*() =
        discard LayerCaptionResources.instance


