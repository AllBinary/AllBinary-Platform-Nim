# Generated Code Do Not Modify
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java

type
    FixedPoint* = ref object of JObject
        ONE*: int32

proc newFixedPoint*(): FixedPoint
proc getInstance*(t: typedesc[FixedPoint]): FixedPoint {.discardable.}
method toFixed*(this: FixedPoint, val: float64): int32 {.base, discardable.}
method toFixed*(this: FixedPoint, val: float32): int32 {.base, discardable.}
method mul*(this: FixedPoint, a: int32, b: int32): int32 {.base, discardable.}
method `div`*(this: FixedPoint, a: int32, b: int32): int32 {.base, discardable.}
method toInt*(this: FixedPoint, fixed: int32): int32 {.base, discardable.}


var FixedPoint_instanceValue: FixedPoint
var FixedPoint_instanceSet = false
var FixedPoint_instanceFailed = false
proc instance*(t: typedesc[FixedPoint]): FixedPoint =
    if not FixedPoint_instanceSet:
        FixedPoint_instanceSet = true
        try:
            FixedPoint_instanceValue = newFixedPoint()
        except JException:
            FixedPoint_instanceFailed = true
            raise
    elif FixedPoint_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FixedPoint")
    FixedPoint_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFixedPoint(this: FixedPoint) =
    this.ONE = 1'i32 shl 16
    discard

proc initFixedPoint*(this: FixedPoint) =
    this.initFieldsFixedPoint()

proc newFixedPoint*(): FixedPoint =
    result = jnewNamed(FixedPoint(), "org.allbinary.animation.FixedPoint")
    initFixedPoint(result)

proc getInstance*(t: typedesc[FixedPoint]): FixedPoint {.discardable.} =
        return FixedPoint.instance

method toFixed*(this: FixedPoint, val: float64): int32 {.base, discardable.} =
        return jToInt32(float64((val * 65536.0)))

method toFixed*(this: FixedPoint, val: float32): int32 {.base, discardable.} =
        return jToInt32(float64((val * 65536.0'f32)))

method mul*(this: FixedPoint, a: int32, b: int32): int32 {.base, discardable.} =
        return jToInt32((ashr((int64(a) *% int64(b)), 16)))

method `div`*(this: FixedPoint, a: int32, b: int32): int32 {.base, discardable.} =
        return jToInt32((((int64(a)) shl 16) div int64(b)))

method toInt*(this: FixedPoint, fixed: int32): int32 {.base, discardable.} =
        return ashr(fixed, 16)

when defined(jStaticCheck):
    proc jStaticCheckFixedPoint() {.used.} =
        discard FixedPoint.getInstance()
        discard FixedPoint.instance


when defined(jClinits):
    proc jclinitFixedPoint*() =
        discard FixedPoint.instance


