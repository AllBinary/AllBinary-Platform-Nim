#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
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
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/game/layer/MultipassWaypointPathRunnable as MultipassWaypointPathRunnableModule
export MultipassWaypointPathRunnableModule

type
    EndRunnable* = ref object of ARunnable
        multipassWaypointPathRunnable*: MultipassWaypointPathRunnable

proc newEndRunnable*(multipassWaypointPathRunnable: MultipassWaypointPathRunnable): EndRunnable
proc initEndRunnable*(this: EndRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable)
method run*(this: EndRunnable)


# Java field initializers run after the base initializer
proc initFieldsEndRunnable(this: EndRunnable) =
    
    discard

proc initEndRunnable*(this: EndRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable) =
        initARunnable(this)
        this.initFieldsEndRunnable()
        this.multipassWaypointPathRunnable = multipassWaypointPathRunnable

proc newEndRunnable*(multipassWaypointPathRunnable: MultipassWaypointPathRunnable): EndRunnable =
    result = EndRunnable()
    initEndRunnable(result, multipassWaypointPathRunnable)

method run*(this: EndRunnable) =
        this.multipassWaypointPathRunnable.processEndRunnable()

when declared(newEndRunnableHook1):
    newEndRunnableHook1 = proc (multipassWaypointPathRunnable: MultipassWaypointPathRunnable): ARunnable = newEndRunnable(multipassWaypointPathRunnable)

