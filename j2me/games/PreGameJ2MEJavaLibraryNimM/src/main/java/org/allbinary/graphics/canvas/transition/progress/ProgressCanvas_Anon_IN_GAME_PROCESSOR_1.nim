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
# package org.allbinary.graphics.canvas.transition.progress

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/canvas/Processor as ProcessorModule
export ProcessorModule
import org/allbinary/thread/ThreadPool as ThreadPoolModule
export ThreadPoolModule

type
    ProgressCanvas_Anon_IN_GAME_PROCESSOR_1* = ref object of Processor
        pathFindingThreadPool*: ThreadPool

proc newProgressCanvas_Anon_IN_GAME_PROCESSOR_1*(): ProgressCanvas_Anon_IN_GAME_PROCESSOR_1
proc initProgressCanvas_Anon_IN_GAME_PROCESSOR_1*(this: ProgressCanvas_Anon_IN_GAME_PROCESSOR_1)
method process*(this: ProgressCanvas_Anon_IN_GAME_PROCESSOR_1)

import org/allbinary/thread/PathFindingThreadPool as PathFindingThreadPoolModule
export PathFindingThreadPoolModule


# Java field initializers run after the base initializer
proc initFieldsProgressCanvas_Anon_IN_GAME_PROCESSOR_1(this: ProgressCanvas_Anon_IN_GAME_PROCESSOR_1) =
    
    discard

proc initProgressCanvas_Anon_IN_GAME_PROCESSOR_1*(this: ProgressCanvas_Anon_IN_GAME_PROCESSOR_1) =
        initProcessor(this)
        this.initFieldsProgressCanvas_Anon_IN_GAME_PROCESSOR_1()
        this.pathFindingThreadPool = PathFindingThreadPool.getInstance()

proc newProgressCanvas_Anon_IN_GAME_PROCESSOR_1*(): ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 =
    result = jnewNamed(ProgressCanvas_Anon_IN_GAME_PROCESSOR_1(), "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Anon_IN_GAME_PROCESSOR_1")
    initProgressCanvas_Anon_IN_GAME_PROCESSOR_1(result)

method process*(this: ProgressCanvas_Anon_IN_GAME_PROCESSOR_1) =
        this.pathFindingThreadPool.runAPriorityTask()

when declared(newProgressCanvas_Anon_IN_GAME_PROCESSOR_1Hook0):
    newProgressCanvas_Anon_IN_GAME_PROCESSOR_1Hook0 = proc (): Processor = newProgressCanvas_Anon_IN_GAME_PROCESSOR_1()

