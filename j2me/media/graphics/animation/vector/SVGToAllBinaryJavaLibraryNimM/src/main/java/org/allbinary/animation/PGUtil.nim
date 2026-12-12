# Generated Code Do Not Modify
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PGUtil* = ref object of JObject

proc newPGUtil*(): PGUtil
proc getInstance*(t: typedesc[PGUtil]): PGUtil {.discardable.}
method flattenCubicBezier*(this: PGUtil, x0: int32, y0: int32, x1: int32, y1: int32, x2: int32, y2: int32, x3: int32, y3: int32, outX: JArray[int32], outY: JArray[int32], count: JArray[int32], maxPoints: int32) {.base.}

import org/allbinary/animation/FixedPoint as FixedPointModule
export FixedPointModule

var PGUtil_instanceValue: PGUtil
var PGUtil_instanceSet = false
var PGUtil_instanceFailed = false
proc instance*(t: typedesc[PGUtil]): PGUtil =
    if not PGUtil_instanceSet:
        PGUtil_instanceSet = true
        try:
            PGUtil_instanceValue = newPGUtil()
        except JException:
            PGUtil_instanceFailed = true
            raise
    elif PGUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PGUtil")
    PGUtil_instanceValue


proc initPGUtil*(this: PGUtil) =
    discard

proc newPGUtil*(): PGUtil =
    result = jnewNamed(PGUtil(), "org.allbinary.animation.PGUtil")
    initPGUtil(result)

proc getInstance*(t: typedesc[PGUtil]): PGUtil {.discardable.} =
        return PGUtil.instance

method flattenCubicBezier*(this: PGUtil, x0: int32, y0: int32, x1: int32, y1: int32, x2: int32, y2: int32, x3: int32, y3: int32, outX: JArray[int32], outY: JArray[int32], count: JArray[int32], maxPoints: int32) {.base.} =
        let fixedPoint: FixedPoint = FixedPoint.getInstance()
        var steps: int32 = 10
        block:
            var i: int32 = 1
            while i <= steps:
                defer: i = i +% 1
                var jt: int32 = fixedPoint.`div`(fixedPoint.toFixed(float64(i)), fixedPoint.toFixed(float32(steps)))
                var mt: int32 = fixedPoint.ONE -% jt
                var mt3: int32 = fixedPoint.mul(fixedPoint.mul(mt, mt), mt)
                var mt2t3: int32 = 3 *% fixedPoint.mul(fixedPoint.mul(mt, mt), jt)
                var mtt23: int32 = 3 *% fixedPoint.mul(fixedPoint.mul(mt, jt), jt)
                var t3: int32 = fixedPoint.mul(fixedPoint.mul(jt, jt), jt)
                var x: int32 = fixedPoint.mul(mt3, x0) +% fixedPoint.mul(mt2t3, x1) +% fixedPoint.mul(mtt23, x2) +% fixedPoint.mul(t3, x3)
                var y: int32 = fixedPoint.mul(mt3, y0) +% fixedPoint.mul(mt2t3, y1) +% fixedPoint.mul(mtt23, y2) +% fixedPoint.mul(t3, y3)
                if count[0] < maxPoints:
                    outX[count[0]] = x
                    outY[count[0]] = y
                    count[0] = count[0] +% 1

when defined(jStaticCheck):
    proc jStaticCheckPGUtil() {.used.} =
        discard PGUtil.getInstance()
        discard PGUtil.instance


when defined(jClinits):
    proc jclinitPGUtil*() =
        discard PGUtil.instance


