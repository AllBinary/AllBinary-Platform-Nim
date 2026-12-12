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
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule

type
    RTSLayerEvent* = ref object of AllBinaryEventObject
        rtsLayer*: PathFindingLayerInterface

proc newRTSLayerEvent*(rtsLayer: PathFindingLayerInterface): RTSLayerEvent
proc initRTSLayerEvent*(this: RTSLayerEvent, rtsLayer: PathFindingLayerInterface)
method toString*(this: RTSLayerEvent): string {.discardable.}
method getRtsLayer*(this: RTSLayerEvent): PathFindingLayerInterface {.base, discardable.}
method setRtsLayer*(this: RTSLayerEvent, rtsLayer: PathFindingLayerInterface) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule


# Java field initializers run after the base initializer
proc initFieldsRTSLayerEvent(this: RTSLayerEvent) =
    this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    discard

proc initRTSLayerEvent*(this: RTSLayerEvent, rtsLayer: PathFindingLayerInterface) =
        initAllBinaryEventObject(this, rtsLayer)
        this.initFieldsRTSLayerEvent()

proc newRTSLayerEvent*(rtsLayer: PathFindingLayerInterface): RTSLayerEvent =
    result = jnewNamed(RTSLayerEvent(), "org.allbinary.game.layer.RTSLayerEvent")
    initRTSLayerEvent(result, rtsLayer)

method toString*(this: RTSLayerEvent): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("RTSLayerEvent: \n")
        stringBuffer.append("RTSLayer: ")
        stringBuffer.append(this.getRtsLayer().toString())
        return stringBuffer.toString()

method getRtsLayer*(this: RTSLayerEvent): PathFindingLayerInterface {.base, discardable.} =
        return this.rtsLayer

method setRtsLayer*(this: RTSLayerEvent, rtsLayer: PathFindingLayerInterface) {.base.} =
        this.rtsLayer = rtsLayer

when declared(newRTSLayerEventHook1):
    newRTSLayerEventHook1 = proc (rtsLayer: PathFindingLayerInterface): AllBinaryEventObject = newRTSLayerEvent(rtsLayer)

