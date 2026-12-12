# Generated Code Do Not Modify
# package org.allbinary.time

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/time/TimeTypeUtil as TimeTypeUtilModule
export TimeTypeUtilModule

type
    TestableTimeTypeUtil* = ref object of TimeTypeUtil
        hour*: int32

proc newTestableTimeTypeUtil*(hour: int32): TestableTimeTypeUtil
proc initTestableTimeTypeUtil*(this: TestableTimeTypeUtil, hour: int32)
method getHourOfDay*(this: TestableTimeTypeUtil): int32 {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTestableTimeTypeUtil(this: TestableTimeTypeUtil) =
    
    discard

proc initTestableTimeTypeUtil*(this: TestableTimeTypeUtil, hour: int32) =
        initTimeTypeUtil(this)
        this.initFieldsTestableTimeTypeUtil()
        this.hour = hour

proc newTestableTimeTypeUtil*(hour: int32): TestableTimeTypeUtil =
    result = jnewNamed(TestableTimeTypeUtil(), "org.allbinary.time.TestableTimeTypeUtil")
    initTestableTimeTypeUtil(result, hour)

method getHourOfDay*(this: TestableTimeTypeUtil): int32 {.discardable.} =
        return this.hour

when declared(newTestableTimeTypeUtilHook1):
    newTestableTimeTypeUtilHook1 = proc (hour: int32): TimeTypeUtil = newTestableTimeTypeUtil(hour)

