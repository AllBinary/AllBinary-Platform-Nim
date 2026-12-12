# Generated Code Do Not Modify
# package org.allbinary.time

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Calendar as CalendarModule
export CalendarModule

type
    TimeTypeUtil* = ref object of JObject
        NIGHT*: string
        DAY*: string

proc newTimeTypeUtil*(): TimeTypeUtil
proc getInstance*(t: typedesc[TimeTypeUtil]): TimeTypeUtil {.discardable.}
method isNight*(this: TimeTypeUtil): bool {.base, discardable.}
method getHourOfDay*(this: TimeTypeUtil): int32 {.base, discardable.}
method getNightOrDay*(this: TimeTypeUtil): string {.base, discardable.}
method getHourOfDay*(this: TimeTypeUtil, timeInMillis: int64): int32 {.base, discardable.}
method isNight*(this: TimeTypeUtil, timeInMillis: int64): bool {.base, discardable.}
method getNightOrDay*(this: TimeTypeUtil, timeInMillis: int64): string {.base, discardable.}


var TimeTypeUtil_instanceValue: TimeTypeUtil
var TimeTypeUtil_instanceSet = false
var TimeTypeUtil_instanceFailed = false
proc instance*(t: typedesc[TimeTypeUtil]): TimeTypeUtil =
    if not TimeTypeUtil_instanceSet:
        TimeTypeUtil_instanceSet = true
        try:
            TimeTypeUtil_instanceValue = newTimeTypeUtil()
        except JException:
            TimeTypeUtil_instanceFailed = true
            raise
    elif TimeTypeUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TimeTypeUtil")
    TimeTypeUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTimeTypeUtil(this: TimeTypeUtil) =
    this.NIGHT = "Night"
    this.DAY = "Day"
    discard

proc initTimeTypeUtil*(this: TimeTypeUtil) =
    this.initFieldsTimeTypeUtil()

proc newTimeTypeUtil*(): TimeTypeUtil =
    result = jnewNamed(TimeTypeUtil(), "org.allbinary.time.TimeTypeUtil")
    initTimeTypeUtil(result)

proc getInstance*(t: typedesc[TimeTypeUtil]): TimeTypeUtil {.discardable.} =
        return TimeTypeUtil.instance

method isNight*(this: TimeTypeUtil): bool {.base, discardable.} =
        let hoursOfDay: int32 = this.getHourOfDay()
        return hoursOfDay < 6 or hoursOfDay > 18

method getHourOfDay*(this: TimeTypeUtil): int32 {.base, discardable.} =
        let calendar: Calendar = Calendar.getInstance()
        return calendar.get(Calendar.HOUR_OF_DAY)

method getNightOrDay*(this: TimeTypeUtil): string {.base, discardable.} =
        return (if this.isNight(): this.NIGHT else: this.DAY)

method getHourOfDay*(this: TimeTypeUtil, timeInMillis: int64): int32 {.base, discardable.} =
        let calendar: Calendar = Calendar.getInstance()
        calendar.setTimeInMillis(timeInMillis)
        return calendar.get(Calendar.HOUR_OF_DAY)

method isNight*(this: TimeTypeUtil, timeInMillis: int64): bool {.base, discardable.} =
        let hoursOfDay: int32 = this.getHourOfDay(timeInMillis)
        return hoursOfDay < 6 or hoursOfDay > 18

method getNightOrDay*(this: TimeTypeUtil, timeInMillis: int64): string {.base, discardable.} =
        return (if this.isNight(timeInMillis): this.NIGHT else: this.DAY)

when defined(jStaticCheck):
    proc jStaticCheckTimeTypeUtil() {.used.} =
        discard TimeTypeUtil.getInstance()
        discard TimeTypeUtil.instance


when defined(jClinits):
    proc jclinitTimeTypeUtil*() =
        discard TimeTypeUtil.instance


