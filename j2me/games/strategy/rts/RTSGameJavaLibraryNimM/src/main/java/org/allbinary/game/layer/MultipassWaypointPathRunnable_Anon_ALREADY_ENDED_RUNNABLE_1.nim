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

type
    MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1* = ref object of ARunnable

proc newMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1*(): MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1
proc initMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1*(this: MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1)
method run*(this: MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1)



proc initMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1*(this: MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1) =
        initARunnable(this)

proc newMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1*(): MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 =
    result = jnewNamed(MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1(), "org.allbinary.game.layer.MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1")
    initMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1(result)

method run*(this: MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1) =
        raise newJException("RuntimeException", "")

when declared(newMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1Hook0):
    newMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1Hook0 = proc (): ARunnable = newMultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1()

