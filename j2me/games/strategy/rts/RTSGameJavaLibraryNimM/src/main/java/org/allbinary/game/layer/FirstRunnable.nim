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
import org/allbinary/game/layer/MultipassWaypointPathRunnable as MultipassWaypointPathRunnableModule

type
    FirstRunnable* = ref object of ARunnable
        jouter*: MultipassWaypointPathRunnable
        multipassWaypointPathRunnable*: MultipassWaypointPathRunnable

proc newFirstRunnable*(jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable): FirstRunnable
proc initFirstRunnable*(this: FirstRunnable, jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable)
method run*(this: FirstRunnable)

import org/allbinary/game/layer/MultipassWaypointPathRunnable as MultipassWaypointPathRunnableOuterModule


# Java field initializers run after the base initializer
proc initFieldsFirstRunnable(this: FirstRunnable) =
    
    discard

proc initFirstRunnable*(this: FirstRunnable, jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable) =
        this.jouter = jouter
        initARunnable(this)
        this.initFieldsFirstRunnable()
        this.multipassWaypointPathRunnable = multipassWaypointPathRunnable

proc newFirstRunnable*(jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable): FirstRunnable =
    result = jnewNamed(FirstRunnable(), "org.allbinary.game.layer.FirstRunnable")
    initFirstRunnable(result, jouter, multipassWaypointPathRunnable)

method run*(this: FirstRunnable) =
        this.multipassWaypointPathRunnable.processFirstRunnable()

