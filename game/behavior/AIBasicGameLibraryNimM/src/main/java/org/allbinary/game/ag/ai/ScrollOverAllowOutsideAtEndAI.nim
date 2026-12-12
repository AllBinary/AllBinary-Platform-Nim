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
# package org.allbinary.game.ag.ai

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/ai/BasicAI as BasicAIModule
export BasicAIModule
import org/allbinary/game/input/GameInput as GameInputModule
export GameInputModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule

type
    ScrollOverAllowOutsideAtEndAI* = ref object of BasicAI

proc newScrollOverAllowOutsideAtEndAI*(ownerLayerInterface: AllBinaryLayer, gameInput: GameInput): ScrollOverAllowOutsideAtEndAI
proc initScrollOverAllowOutsideAtEndAI*(this: ScrollOverAllowOutsideAtEndAI, ownerLayerInterface: AllBinaryLayer, gameInput: GameInput)
method processAI*(this: ScrollOverAllowOutsideAtEndAI, allBinaryLayerManager: AllBinaryLayerManager)

import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule


proc initScrollOverAllowOutsideAtEndAI*(this: ScrollOverAllowOutsideAtEndAI, ownerLayerInterface: AllBinaryLayer, gameInput: GameInput) =
        initBasicAI(this, ownerLayerInterface, gameInput)

proc newScrollOverAllowOutsideAtEndAI*(ownerLayerInterface: AllBinaryLayer, gameInput: GameInput): ScrollOverAllowOutsideAtEndAI =
    result = jnewNamed(ScrollOverAllowOutsideAtEndAI(), "org.allbinary.game.ag.ai.ScrollOverAllowOutsideAtEndAI")
    initScrollOverAllowOutsideAtEndAI(result, ownerLayerInterface, gameInput)

method processAI*(this: ScrollOverAllowOutsideAtEndAI, allBinaryLayerManager: AllBinaryLayerManager) =
        var ownerLayerInterface: AllBinaryLayer = this.getOwnerLayerInterface()
        var x: int32 = ownerLayerInterface.getXP()
        var y: int32 = ownerLayerInterface.getYP()
        var width: int32 = ownerLayerInterface.getWidth()
        var height: int32 = ownerLayerInterface.getHeight()
        var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        if x > displayInfo.getLastWidth():
            ownerLayerInterface.setPosition(-width, y, ownerLayerInterface.getZP())
        if y > displayInfo.getLastHeight():
            ownerLayerInterface.setPosition(x, -height, ownerLayerInterface.getZP())
        if x < -width:
            ownerLayerInterface.setPosition(displayInfo.getLastWidth() +% width, y, ownerLayerInterface.getZP())
        if y < -height:
            ownerLayerInterface.setPosition(x, displayInfo.getLastHeight() +% height, ownerLayerInterface.getZP())

when declared(newScrollOverAllowOutsideAtEndAIHook2):
    newScrollOverAllowOutsideAtEndAIHook2 = proc (ownerLayerInterface: AllBinaryLayer, gameInput: GameInput): BasicAI = newScrollOverAllowOutsideAtEndAI(ownerLayerInterface, gameInput)

