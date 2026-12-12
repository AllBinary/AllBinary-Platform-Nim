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
# package org.allbinary.thread

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/thread/ThreadPool as ThreadPoolModule
export ThreadPoolModule

#This is mainly for network communications.
type
    ImageThreadPool* = ref object of ThreadPool
        logUtilOfImageThreadPool*: LogUtil

proc newImageThreadPool*(poolName: string, numThreads: int32, priority: int32): ImageThreadPool
proc initImageThreadPool*(this: ImageThreadPool, poolName: string, numThreads: int32, priority: int32)
proc getInstance*(t: typedesc[ImageThreadPool]): ThreadPool {.discardable.}
method runTask*(this: ImageThreadPool, task: Runnable)
method startTask*(this: ImageThreadPool, task: Runnable)
method completedTask*(this: ImageThreadPool, task: Runnable)


var ImageThreadPool_instanceValue: ThreadPool
var ImageThreadPool_instanceSet = false
var ImageThreadPool_instanceFailed = false
proc instance*(t: typedesc[ImageThreadPool]): ThreadPool =
    if not ImageThreadPool_instanceSet:
        ImageThreadPool_instanceSet = true
        try:
            ImageThreadPool_instanceValue = newImageThreadPool("ImageLoader", 1, ThreadPool.NORMAL_PRIORITY)
        except JException:
            ImageThreadPool_instanceFailed = true
            raise
    elif ImageThreadPool_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageThreadPool")
    ImageThreadPool_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageThreadPool(this: ImageThreadPool) =
    this.logUtilOfImageThreadPool = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImageThreadPool]): ThreadPool {.discardable.} =
        return ImageThreadPool.instance

proc initImageThreadPool*(this: ImageThreadPool, poolName: string, numThreads: int32, priority: int32) =
        initThreadPool(this, poolName, numThreads, priority)
        this.initFieldsImageThreadPool()

proc newImageThreadPool*(poolName: string, numThreads: int32, priority: int32): ImageThreadPool =
    result = jnewNamed(ImageThreadPool(), "org.allbinary.thread.ImageThreadPool")
    initImageThreadPool(result, poolName, numThreads, priority)

method runTask*(this: ImageThreadPool, task: Runnable) =
        jSuperStatement(procCall(ThreadPool(this).runTask(task)))

method startTask*(this: ImageThreadPool, task: Runnable) =
        discard

method completedTask*(this: ImageThreadPool, task: Runnable) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckImageThreadPool() {.used.} =
        discard ImageThreadPool.getInstance()
        discard ImageThreadPool.instance


when defined(jClinits):
    proc jclinitImageThreadPool*() =
        discard ImageThreadPool.instance


when declared(newImageThreadPoolHook3):
    newImageThreadPoolHook3 = proc (poolName: string, numThreads: int32, priority: int32): ThreadPool = newImageThreadPool(poolName, numThreads, priority)

