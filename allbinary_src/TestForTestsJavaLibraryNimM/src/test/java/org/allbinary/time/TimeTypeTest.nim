# Generated Code Do Not Modify
# package org.allbinary.time

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Calendar as CalendarModule
export CalendarModule
import org/allbinary/time/TestableTimeTypeUtil as TestableTimeTypeUtilModule
export TestableTimeTypeUtilModule

type
    TimeTypeTest* = ref object of JObject

proc newTimeTypeTest*(): TimeTypeTest
proc millisForHourLocal*(t: typedesc[TimeTypeTest], hour: int32): int64 {.discardable.}
method isNight_returnsTrue_for_hours_less_than_6*(this: TimeTypeTest) {.base.}
method isNight_returnsTrue_for_hours_greater_than_18*(this: TimeTypeTest) {.base.}
method isNight_returnsFalse_for_boundary_hours_6_and_18*(this: TimeTypeTest) {.base.}
method getNightOrDay_returns_expected_label*(this: TimeTypeTest) {.base.}
method getHourOfDay_long_converts_epoch_to_local_hour*(this: TimeTypeTest) {.base.}
method isNight_long_expected_ranges*(this: TimeTypeTest) {.base.}
method getNightOrDay_long_consistency*(this: TimeTypeTest) {.base.}
method boundaries_day_for_long_based_api*(this: TimeTypeTest) {.base.}
method constants_accessible_and_stable*(this: TimeTypeTest) {.base.}
method getInstance_returns_same_singleton*(this: TimeTypeTest) {.base.}

import org/junit/jupiter/api/Assertions as AssertionsModule
export AssertionsModule
import org/allbinary/time/TimeTypeUtil as TimeTypeUtilModule
export TimeTypeUtilModule


proc initTimeTypeTest*(this: TimeTypeTest) =
    discard

proc newTimeTypeTest*(): TimeTypeTest =
    result = jnewNamed(TimeTypeTest(), "org.allbinary.time.TimeTypeTest")
    initTimeTypeTest(result)

proc millisForHourLocal*(t: typedesc[TimeTypeTest], hour: int32): int64 {.discardable.} =
        var cal: Calendar = Calendar.getInstance()
        cal.set(Calendar.HOUR_OF_DAY, hour)
        cal.set(Calendar.MINUTE, 0)
        cal.set(Calendar.SECOND, 0)
        cal.set(Calendar.MILLISECOND, 0)
        return cal.getTimeInMillis()

method isNight_returnsTrue_for_hours_less_than_6*(this: TimeTypeTest) {.base.} =
        for jeachItem_h in jEach(newJArrayFromInts[int32]([0, 1, 2, 3, 4, 5])):
            let h = jUnboxInteger(jeachItem_h)
            var util: TimeTypeUtil = newTestableTimeTypeUtil(h)
            Assertions.assertTrue(util.isNight(), jstr("Expected night for hour=") & jstr(h))

method isNight_returnsTrue_for_hours_greater_than_18*(this: TimeTypeTest) {.base.} =
        for jeachItem_h in jEach(newJArrayFromInts[int32]([19, 20, 21, 22, 23])):
            let h = jUnboxInteger(jeachItem_h)
            var util: TimeTypeUtil = newTestableTimeTypeUtil(h)
            Assertions.assertTrue(util.isNight(), jstr("Expected night for hour=") & jstr(h))

method isNight_returnsFalse_for_boundary_hours_6_and_18*(this: TimeTypeTest) {.base.} =
        for jeachItem_h in jEach(newJArrayFromInts[int32]([6, 18])):
            let h = jUnboxInteger(jeachItem_h)
            var util: TimeTypeUtil = newTestableTimeTypeUtil(h)
            Assertions.assertFalse(util.isNight(), jstr("Expected day for boundary hour=") & jstr(h))

method getNightOrDay_returns_expected_label*(this: TimeTypeTest) {.base.} =
        var nightUtil: TimeTypeUtil = newTestableTimeTypeUtil(0)
        Assertions.assertEquals(nightUtil.NIGHT, nightUtil.getNightOrDay())
        var dayUtil: TimeTypeUtil = newTestableTimeTypeUtil(12)
        Assertions.assertEquals(dayUtil.DAY, dayUtil.getNightOrDay())

method getHourOfDay_long_converts_epoch_to_local_hour*(this: TimeTypeTest) {.base.} =
        var util: TimeTypeUtil = newTimeTypeUtil()
        for jeachItem_h in jEach(newJArrayFromInts[int32]([0, 6, 12, 18, 23])):
            let h = jUnboxInteger(jeachItem_h)
            var millis: int64 = TimeTypeTest.millisForHourLocal(h)
            Assertions.assertEquals(h, util.getHourOfDay(millis), jstr("Hour mismatch for h=") & jstr(h))

method isNight_long_expected_ranges*(this: TimeTypeTest) {.base.} =
        var util: TimeTypeUtil = newTimeTypeUtil()
        for jeachItem_h in jEach(newJArrayFromInts[int32]([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23])):
            let h = jUnboxInteger(jeachItem_h)
            var millis: int64 = TimeTypeTest.millisForHourLocal(h)
            Assertions.assertTrue(util.isNight(millis), jstr("Expected night for hour=") & jstr(h))
        for jeachItem_h in jEach(newJArrayFromInts[int32]([6, 7, 12, 18])):
            let h = jUnboxInteger(jeachItem_h)
            var millis: int64 = TimeTypeTest.millisForHourLocal(h)
            Assertions.assertFalse(util.isNight(millis), jstr("Expected day for hour=") & jstr(h))

method getNightOrDay_long_consistency*(this: TimeTypeTest) {.base.} =
        var util: TimeTypeUtil = newTimeTypeUtil()
        var nightMillis: int64 = TimeTypeTest.millisForHourLocal(0)
        var dayMillis: int64 = TimeTypeTest.millisForHourLocal(12)
        Assertions.assertEquals(util.NIGHT, util.getNightOrDay(nightMillis))
        Assertions.assertEquals(util.DAY, util.getNightOrDay(dayMillis))

method boundaries_day_for_long_based_api*(this: TimeTypeTest) {.base.} =
        var util: TimeTypeUtil = newTimeTypeUtil()
        for jeachItem_h in jEach(newJArrayFromInts[int32]([6, 18])):
            let h = jUnboxInteger(jeachItem_h)
            var millis: int64 = TimeTypeTest.millisForHourLocal(h)
            Assertions.assertFalse(util.isNight(millis))
            Assertions.assertEquals(util.DAY, util.getNightOrDay(millis))

method constants_accessible_and_stable*(this: TimeTypeTest) {.base.} =
        var util: TimeTypeUtil = newTimeTypeUtil()
        Assertions.assertEquals("Night", util.NIGHT)
        Assertions.assertEquals("Day", util.DAY)

method getInstance_returns_same_singleton*(this: TimeTypeTest) {.base.} =
        var a: TimeTypeUtil = TimeTypeUtil.getInstance()
        var b: TimeTypeUtil = TimeTypeUtil.getInstance()
        Assertions.assertSame(a, b)

when defined(jStaticCheck):
    proc jStaticCheckTimeTypeTest() {.used.} =
        discard TimeTypeTest.millisForHourLocal(default(int32))


