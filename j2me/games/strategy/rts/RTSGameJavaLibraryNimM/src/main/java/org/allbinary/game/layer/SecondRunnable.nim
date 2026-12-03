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

#    private boolean first = true;
type
    SecondRunnable* = ref object of ARunnable
        multipassWaypointPathRunnable*: MultipassWaypointPathRunnable

proc newSecondRunnable*(multipassWaypointPathRunnable: MultipassWaypointPathRunnable): SecondRunnable
proc initSecondRunnable*(this: SecondRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable)
method run*(this: SecondRunnable)


# Java field initializers run after the base initializer
proc initFieldsSecondRunnable(this: SecondRunnable) =
    
    discard

proc initSecondRunnable*(this: SecondRunnable, multipassWaypointPathRunnable: MultipassWaypointPathRunnable) =
        initARunnable(this)
        this.initFieldsSecondRunnable()
        this.multipassWaypointPathRunnable = multipassWaypointPathRunnable

proc newSecondRunnable*(multipassWaypointPathRunnable: MultipassWaypointPathRunnable): SecondRunnable =
    result = SecondRunnable()
    initSecondRunnable(result, multipassWaypointPathRunnable)

method run*(this: SecondRunnable) =
        this.multipassWaypointPathRunnable.processSecondRunnable()

when declared(newSecondRunnableHook1):
    newSecondRunnableHook1 = proc (multipassWaypointPathRunnable: MultipassWaypointPathRunnable): ARunnable = newSecondRunnable(multipassWaypointPathRunnable)

