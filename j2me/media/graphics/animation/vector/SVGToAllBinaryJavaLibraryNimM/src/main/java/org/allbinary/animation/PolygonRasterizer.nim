# Generated Code Do Not Modify
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PolygonRasterizer* = ref object of JObject

proc newPolygonRasterizer*(): PolygonRasterizer
proc getInstance*(t: typedesc[PolygonRasterizer]): PolygonRasterizer {.discardable.}
method getPixelBuffer*(this: PolygonRasterizer, svgPath: string, pathX: JArray[int32], pathY: JArray[int32], pixelBuffer: JArray[int32], width: int32, height: int32): JArray[int32] {.base, discardable.}
method fillPolygon*(this: PolygonRasterizer, polyX: JArray[int32], polyY: JArray[int32], numPoints: int32, buffer: JArray[int32], width: int32, height: int32, colorRGB: int32) {.base.}
method main*(this: PolygonRasterizer, args: JArray[string]) {.base.}

import org/allbinary/animation/PathParser as PathParserModule
export PathParserModule
import org/allbinary/animation/FixedPoint as FixedPointModule
export FixedPointModule

var PolygonRasterizer_instanceValue: PolygonRasterizer
var PolygonRasterizer_instanceSet = false
var PolygonRasterizer_instanceFailed = false
proc instance*(t: typedesc[PolygonRasterizer]): PolygonRasterizer =
    if not PolygonRasterizer_instanceSet:
        PolygonRasterizer_instanceSet = true
        try:
            PolygonRasterizer_instanceValue = newPolygonRasterizer()
        except JException:
            PolygonRasterizer_instanceFailed = true
            raise
    elif PolygonRasterizer_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PolygonRasterizer")
    PolygonRasterizer_instanceValue


proc initPolygonRasterizer*(this: PolygonRasterizer) =
    discard

proc newPolygonRasterizer*(): PolygonRasterizer =
    result = jnewNamed(PolygonRasterizer(), "org.allbinary.animation.PolygonRasterizer")
    initPolygonRasterizer(result)

proc getInstance*(t: typedesc[PolygonRasterizer]): PolygonRasterizer {.discardable.} =
        return PolygonRasterizer.instance

method getPixelBuffer*(this: PolygonRasterizer, svgPath: string, pathX: JArray[int32], pathY: JArray[int32], pixelBuffer: JArray[int32], width: int32, height: int32): JArray[int32] {.base, discardable.} =
        let pointCount: int32 = PathParser.parsePath(svgPath, pathX, pathY, pathX.length)
        block:
            var i: int32 = 0
            while i < pixelBuffer.length:
                defer: i = i +% 1
                pixelBuffer[i] = cast[int32](0xFFFFFFFF'u32)
        PolygonRasterizer.getInstance().fillPolygon(pathX, pathY, pointCount, pixelBuffer, width, height, cast[int32](0xFFFF00FF'u32))
        return pixelBuffer

method fillPolygon*(this: PolygonRasterizer, polyX: JArray[int32], polyY: JArray[int32], numPoints: int32, buffer: JArray[int32], width: int32, height: int32, colorRGB: int32) {.base.} =
        if numPoints < 3:
            return
        let fixedPoint: FixedPoint = FixedPoint.getInstance()
        var x: JArray[int32] = newJArray[int32](numPoints, default(int32))
        var y: JArray[int32] = newJArray[int32](numPoints, default(int32))
        var minY: int32 = height
        var maxY: int32 = 0
        block:
            var i: int32 = 0
            while i < numPoints:
                defer: i = i +% 1
                x[i] = fixedPoint.toInt(polyX[i])
                y[i] = fixedPoint.toInt(polyY[i])
                if y[i] < minY:
                    minY = y[i]
                if y[i] > maxY:
                    maxY = y[i]
        if minY < 0:
            minY = 0
        if maxY >= height:
            maxY = height -% 1
        var scanlineX: JArray[int32] = newJArray[int32](numPoints, default(int32))
        block:
            var scanY: int32 = minY
            while scanY <= maxY:
                defer: scanY = scanY +% 1
                var intersectCount: int32 = 0
                block:
                    var i: int32 = 0
                    while i < numPoints:
                        defer: i = i +% 1
                        var next: int32 = (i +% 1) mod numPoints
                        var x1: int32 = x[i]
                        var y1: int32 = y[i]
                        var x2: int32 = x[next]
                        var y2: int32 = y[next]
                        if (y1 < scanY and y2 >= scanY) or (y2 < scanY and y1 >= scanY):
                            if y2 != y1:
                                var interX: int32 = x1 +% (scanY -% y1) *% (x2 -% x1) div (y2 -% y1)
                                scanlineX[jPostIncrement(intersectCount)] = interX
                block:
                    var i: int32 = 0
                    while i < intersectCount -% 1:
                        defer: i = i +% 1
                        block:
                            var j: int32 = i +% 1
                            while j < intersectCount:
                                defer: j = j +% 1
                                if scanlineX[i] > scanlineX[j]:
                                    var temp: int32 = scanlineX[i]
                                    scanlineX[i] = scanlineX[j]
                                    scanlineX[j] = temp
                block:
                    var i: int32 = 0
                    while i < intersectCount:
                        defer: i = i +% 2
                        if i +% 1 >= intersectCount:
                            break
                        var startX: int32 = scanlineX[i]
                        var endX: int32 = scanlineX[i +% 1]
                        if startX < 0:
                            startX = 0
                        if endX >= width:
                            endX = width -% 1
                        var rowOffset: int32 = scanY *% width
                        block:
                            var pixelX: int32 = startX
                            while pixelX <= endX:
                                defer: pixelX = pixelX +% 1
                                buffer[rowOffset +% pixelX] = colorRGB

method main*(this: PolygonRasterizer, args: JArray[string]) {.base.} =
        let width: int32 = 100
        let height: int32 = 100
        let pathX: JArray[int32] = newJArray[int32](200, default(int32))
        let pathY: JArray[int32] = newJArray[int32](200, default(int32))
        let pixelBuffer: JArray[int32] = newJArray[int32](width *% height, default(int32))
        let svgPath: string = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        PolygonRasterizer.getInstance().getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height)

when defined(jStaticCheck):
    proc jStaticCheckPolygonRasterizer() {.used.} =
        discard PolygonRasterizer.getInstance()
        discard PolygonRasterizer.instance


when defined(jClinits):
    proc jclinitPolygonRasterizer*() =
        discard PolygonRasterizer.instance


