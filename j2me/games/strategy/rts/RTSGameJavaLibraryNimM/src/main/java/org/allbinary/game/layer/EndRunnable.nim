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
    EndRunnable* = ref object of ARunnable
        jouter*: MultipassWaypointPathRunnable
        multipassWaypointPathRunnable*: MultipassWaypointPathRunnable

proc newEndRunnable*(jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable): EndRunnable
proc initEndRunnable*(this: EndRunnable, jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable)
method run*(this: EndRunnable)

import org/allbinary/game/layer/MultipassWaypointPathRunnable as MultipassWaypointPathRunnableOuterModule


# Java field initializers run after the base initializer
proc initFieldsEndRunnable(this: EndRunnable) =
    
    discard

proc initEndRunnable*(this: EndRunnable, jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable) =
        this.jouter = jouter
        initARunnable(this)
        this.initFieldsEndRunnable()
        this.multipassWaypointPathRunnable = multipassWaypointPathRunnable

proc newEndRunnable*(jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable): EndRunnable =
    result = jnewNamed(EndRunnable(), "org.allbinary.game.layer.EndRunnable")
    initEndRunnable(result, jouter, multipassWaypointPathRunnable)

method run*(this: EndRunnable) =
        this.multipassWaypointPathRunnable.processEndRunnable()

