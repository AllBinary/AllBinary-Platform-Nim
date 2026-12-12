# Generated Code Do Not Modify
# package org.allbinary.thread

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/Runnable as RunnableModule
export RunnableModule
import org/allbinary/thread/PriorityRunnable as PriorityRunnableModule
export PriorityRunnableModule

type
    ThreadObjectUtil* = ref object of JObject
        NULL_PRIORITY_RUNNABLE*: PriorityRunnable

proc newThreadObjectUtil*(): ThreadObjectUtil
proc getInstance*(t: typedesc[ThreadObjectUtil]): ThreadObjectUtil {.discardable.}
method notifyObject*(this: ThreadObjectUtil, anyType: JObject) {.base.}
method waitObject*(this: ThreadObjectUtil, anyType: JObject) {.base.}
method waitObjectFor*(this: ThreadObjectUtil, anyType: JObject, delay: int64) {.base.}
method processThread*(this: ThreadObjectUtil, runnable: Runnable) {.base.}

import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/thread/NullPriorityRunnable as NullPriorityRunnableModule
export NullPriorityRunnableModule

var ThreadObjectUtil_instanceValue: ThreadObjectUtil
var ThreadObjectUtil_instanceSet = false
var ThreadObjectUtil_instanceFailed = false
proc instance*(t: typedesc[ThreadObjectUtil]): ThreadObjectUtil =
    if not ThreadObjectUtil_instanceSet:
        ThreadObjectUtil_instanceSet = true
        try:
            ThreadObjectUtil_instanceValue = newThreadObjectUtil()
        except JException:
            ThreadObjectUtil_instanceFailed = true
            raise
    elif ThreadObjectUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ThreadObjectUtil")
    ThreadObjectUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsThreadObjectUtil(this: ThreadObjectUtil) =
    this.NULL_PRIORITY_RUNNABLE = newNullPriorityRunnable()
    discard

proc initThreadObjectUtil*(this: ThreadObjectUtil) =
    this.initFieldsThreadObjectUtil()

proc newThreadObjectUtil*(): ThreadObjectUtil =
    result = jnewNamed(ThreadObjectUtil(), "org.allbinary.thread.ThreadObjectUtil")
    initThreadObjectUtil(result)

proc getInstance*(t: typedesc[ThreadObjectUtil]): ThreadObjectUtil {.discardable.} =
        return ThreadObjectUtil.instance

method notifyObject*(this: ThreadObjectUtil, anyType: JObject) {.base.} =
        anyType.notify()

method waitObject*(this: ThreadObjectUtil, anyType: JObject) {.base.} =
        anyType.wait()

method waitObjectFor*(this: ThreadObjectUtil, anyType: JObject, delay: int64) {.base.} =
        TsUtil.getInstance().waitFor(anyType, delay)

method processThread*(this: ThreadObjectUtil, runnable: Runnable) {.base.} =
        let thread: JThread = newJThread(runnable)
        thread.start()

when defined(jStaticCheck):
    proc jStaticCheckThreadObjectUtil() {.used.} =
        discard ThreadObjectUtil.getInstance()
        discard ThreadObjectUtil.instance


when defined(jClinits):
    proc jclinitThreadObjectUtil*() =
        discard ThreadObjectUtil.instance


