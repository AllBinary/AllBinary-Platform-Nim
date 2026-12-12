# Generated Code Do Not Modify
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Double as DoubleModule
export DoubleModule

type
    PathParser* = ref object of JObject

proc newPathParser*(): PathParser
proc tokenize*(t: typedesc[PathParser], d: string): JArray[string] {.discardable.}
proc parsePath*(t: typedesc[PathParser], d: string, outX: JArray[int32], outY: JArray[int32], maxPoints: int32): int32 {.discardable.}
proc isCommand*(t: typedesc[PathParser], tok: string): bool {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/animation/FixedPoint as FixedPointModule
export FixedPointModule
import org/allbinary/animation/PGUtil as PGUtilModule
export PGUtilModule


proc initPathParser*(this: PathParser) =
    discard

proc newPathParser*(): PathParser =
    result = jnewNamed(PathParser(), "org.allbinary.animation.PathParser")
    initPathParser(result)

proc tokenize*(t: typedesc[PathParser], d: string): JArray[string] {.discardable.} =
        let tokens: BasicArrayList = newBasicArrayListD()
        let sb: StringBuffer = newStringBuffer()
        block:
            var i: int32 = 0
            while i < jLength(d):
                defer: i = i +% 1
                var c: uint16 = jCharAt(d, i)
                if c == uint16(ord(' ')) or c == uint16(ord(',')) or c == uint16(ord('\t')) or c == uint16(ord('\n')) or c == uint16(ord('\r')):
                    if sb.length() > 0:
                        tokens.add(sb.toString())
                        sb.setLength(0)
                elif c == uint16(ord('M')) or c == uint16(ord('m')) or c == uint16(ord('L')) or c == uint16(ord('l')) or c == uint16(ord('V')) or c == uint16(ord('v')) or c == uint16(ord('C')) or c == uint16(ord('c')) or c == uint16(ord('Z')) or c == uint16(ord('z')):
                    if sb.length() > 0:
                        tokens.add(sb.toString())
                        sb.setLength(0)
                    tokens.add(jstr(c))
                    discard
                else:
                    sb.append(c)
        if sb.length() > 0:
            tokens.add(sb.toString())
        let res: JArray[string] = newJArray[system.string](tokens.size(), "")
        jFillStrings(res, tokens.toArrayType(jObjectArrayOf(res)))
        return res

proc parsePath*(t: typedesc[PathParser], d: string, outX: JArray[int32], outY: JArray[int32], maxPoints: int32): int32 {.discardable.} =
        var tokens: JArray[string] = PathParser.tokenize(d)
        var count: JArray[int32] = newJArrayFromInts[int32]([0])
        let fixedPoint: FixedPoint = FixedPoint.getInstance()
        var curX: int32 = 0
        var curY: int32 = 0
        var startX: int32 = 0
        var startY: int32 = 0
        var idx: int32 = 0
        while idx < tokens.length:
            var tok: string = tokens[jPostIncrement(idx)]
            var cmd: uint16 = jCharAt(tok, 0)
            if cmd == uint16(ord('M')) or cmd == uint16(ord('m')):
                var x: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                var y: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                if cmd == uint16(ord('m')):
                    x = x +% curX
                    y = y +% curY
                curX = x
                curY = y
                startX = x
                startY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = count[0] +% 1
                discard
            elif cmd == uint16(ord('L')) or cmd == uint16(ord('l')):
                var x: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                var y: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                if cmd == uint16(ord('l')):
                    x = x +% curX
                    y = y +% curY
                curX = x
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = count[0] +% 1
                discard
            elif cmd == uint16(ord('V')) or cmd == uint16(ord('v')):
                var y: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                if cmd == uint16(ord('v')):
                    y = y +% curY
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = count[0] +% 1
                discard
            elif cmd == uint16(ord('C')) or cmd == uint16(ord('c')):
                var x1: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                var y1: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                var x2: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                var y2: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                var x3: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                var y3: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                if cmd == uint16(ord('c')):
                    x1 = x1 +% curX
                    y1 = y1 +% curY
                    x2 = x2 +% curX
                    y2 = y2 +% curY
                    x3 = x3 +% curX
                    y3 = y3 +% curY
                PGUtil.getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
                curX = x3
                curY = y3
                discard
            elif cmd == uint16(ord('Z')) or cmd == uint16(ord('z')):
                curX = startX
                curY = startY
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = count[0] +% 1
            while idx < tokens.length and (not PathParser.isCommand(tokens[idx])):
                if cmd == uint16(ord('M')) or cmd == uint16(ord('m')) or cmd == uint16(ord('L')) or cmd == uint16(ord('l')):
                    var x: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                    var y: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                    if cmd == uint16(ord('m')) or cmd == uint16(ord('l')):
                        x = x +% curX
                        y = y +% curY
                    curX = x
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] = count[0] +% 1
                    discard
                elif cmd == uint16(ord('V')) or cmd == uint16(ord('v')):
                    var y: int32 = fixedPoint.toFixed(jParseDouble(tokens[jPostIncrement(idx)]))
                    if cmd == uint16(ord('v')):
                        y = y +% curY
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] = count[0] +% 1
        return count[0]

proc isCommand*(t: typedesc[PathParser], tok: string): bool {.discardable.} =
        var c: uint16 = jCharAt(tok, 0)
        return jIndexOf("MmLlVvCcZz", c) >= 0

when defined(jStaticCheck):
    proc jStaticCheckPathParser() {.used.} =
        discard PathParser.tokenize(default(string))
        discard PathParser.parsePath(default(string), default(JArray[int32]), default(JArray[int32]), default(int32))
        discard PathParser.isCommand(default(string))


