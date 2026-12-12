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

#    private boolean first = true;
type
    SecondRunnable* = ref object of ARunnable
        jouter*: MultipassWaypointPathRunnable
        multipassWaypointPathRunnable*: MultipassWaypointPathRunnable

proc newSecondRunnable*(jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable): SecondRunnable
proc initSecondRunnable*(this: SecondRunnable, jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable)
method run*(this: SecondRunnable)

import org/allbinary/game/layer/MultipassWaypointPathRunnable as MultipassWaypointPathRunnableOuterModule


# Java field initializers run after the base initializer
proc initFieldsSecondRunnable(this: SecondRunnable) =
    
    discard

proc initSecondRunnable*(this: SecondRunnable, jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable) =
        this.jouter = jouter
        initARunnable(this)
        this.initFieldsSecondRunnable()
        this.multipassWaypointPathRunnable = multipassWaypointPathRunnable

proc newSecondRunnable*(jouter: MultipassWaypointPathRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable): SecondRunnable =
    result = jnewNamed(SecondRunnable(), "org.allbinary.game.layer.SecondRunnable")
    initSecondRunnable(result, jouter, multipassWaypointPathRunnable)

method run*(this: SecondRunnable) =
        this.multipassWaypointPathRunnable.processSecondRunnable()

