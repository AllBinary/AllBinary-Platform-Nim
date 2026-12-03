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
    FirstRunnable* = ref object of ARunnable
        multipassWaypointPathRunnable*: MultipassWaypointPathRunnable

proc newFirstRunnable*(multipassWaypointPathRunnable: MultipassWaypointPathRunnable): FirstRunnable
proc initFirstRunnable*(this: FirstRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable)
method run*(this: FirstRunnable)


# Java field initializers run after the base initializer
proc initFieldsFirstRunnable(this: FirstRunnable) =
    
    discard

proc initFirstRunnable*(this: FirstRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable) =
        initARunnable(this)
        this.initFieldsFirstRunnable()
        this.multipassWaypointPathRunnable = multipassWaypointPathRunnable

proc newFirstRunnable*(multipassWaypointPathRunnable: MultipassWaypointPathRunnable): FirstRunnable =
    result = FirstRunnable()
    initFirstRunnable(result, multipassWaypointPathRunnable)

method run*(this: FirstRunnable) =
        this.multipassWaypointPathRunnable.processFirstRunnable()

when declared(newFirstRunnableHook1):
    newFirstRunnableHook1 = proc (multipassWaypointPathRunnable: MultipassWaypointPathRunnable): ARunnable = newFirstRunnable(multipassWaypointPathRunnable)

