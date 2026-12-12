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
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Double as DoubleModule
export DoubleModule
import org/allbinary/graphics/GraphicsStrings as GraphicsStringsModule
export GraphicsStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/json/me/JSONObject as JSONObjectModule
export JSONObjectModule
import org/allbinary/animation/ShapeTypeFactory as ShapeTypeFactoryModule
export ShapeTypeFactoryModule
import org/allbinary/animation/ShapeType as ShapeTypeModule
export ShapeTypeModule

type
    SVGAsJSONSimpleLoader* = ref object of JObject
        graphicsStrings*: GraphicsStrings
        shapeTypeFactory*: ShapeTypeFactory
        KEY_SVG*: string
        KEY_X1*: string
        KEY_Y1*: string
        KEY_X2*: string
        KEY_Y2*: string
        KEY_CX*: string
        KEY_CY*: string
        KEY_R*: string
        KEY_X*: string
        KEY_Y*: string
        ERROR_PARSE_SVG_JSON*: string
        ERROR_MISSING_KEY_PREFIX*: string
        ERROR_INVALID_NUMBER_PREFIX*: string
        ERROR_EXPECTED_OBJECT_PREFIX*: string
        EMPTY_POINTS*: JArray[JArray[int32]]
        SHAPE_SEPARATOR*: JArray[int32]
        CIRCLE_SEGMENTS*: int32

proc newSVGAsJSONSimpleLoader*(): SVGAsJSONSimpleLoader
proc getInstance*(t: typedesc[SVGAsJSONSimpleLoader]): SVGAsJSONSimpleLoader {.discardable.}
method load*(this: SVGAsJSONSimpleLoader, svgAsJson: string): JArray[JArray[int32]] {.base, discardable.}
method addShapes*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, value: JObject, shapeType: ShapeType) {.base.}
method addShape*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, value: JObject, shapeType: ShapeType) {.base.}
method addLine*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, line: JSONObject) {.base.}
method addCircle*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, circle: JSONObject) {.base.}
method addRectangle*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, rectangle: JSONObject) {.base.}
method addPoint*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, x: int32, y: int32) {.base.}
method addSeparator*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList) {.base.}
method readInt*(this: SVGAsJSONSimpleLoader, anyType: JSONObject, key: string): int32 {.base, discardable.}
method readInt*(this: SVGAsJSONSimpleLoader, anyType: JSONObject, key: string, defaultValue: int32): int32 {.base, discardable.}
method toInt*(this: SVGAsJSONSimpleLoader, value: JObject, key: string): int32 {.base, discardable.}
method asObject*(this: SVGAsJSONSimpleLoader, value: JObject, name: string): JSONObject {.base, discardable.}
method toPoints*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList): JArray[JArray[int32]] {.base, discardable.}
proc main*(t: typedesc[SVGAsJSONSimpleLoader], args: JArray[string])

import org/allbinary/logic/math/PrimitiveIntUtil as PrimitiveIntUtilModule
export PrimitiveIntUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/math/PositionStrings as PositionStringsModule
export PositionStringsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/json/me/JSONArray as JSONArrayModule
export JSONArrayModule
import org/json/me/JSONException as JSONExceptionModule
export JSONExceptionModule

var SVGAsJSONSimpleLoader_instanceValue: SVGAsJSONSimpleLoader
var SVGAsJSONSimpleLoader_instanceSet = false
var SVGAsJSONSimpleLoader_instanceFailed = false
proc instance*(t: typedesc[SVGAsJSONSimpleLoader]): SVGAsJSONSimpleLoader =
    if not SVGAsJSONSimpleLoader_instanceSet:
        SVGAsJSONSimpleLoader_instanceSet = true
        try:
            SVGAsJSONSimpleLoader_instanceValue = newSVGAsJSONSimpleLoader()
        except JException:
            SVGAsJSONSimpleLoader_instanceFailed = true
            raise
    elif SVGAsJSONSimpleLoader_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SVGAsJSONSimpleLoader")
    SVGAsJSONSimpleLoader_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSVGAsJSONSimpleLoader(this: SVGAsJSONSimpleLoader) =
    this.graphicsStrings = GraphicsStrings.getInstance()
    this.shapeTypeFactory = ShapeTypeFactory.getInstance()
    this.KEY_SVG = "svg"
    this.KEY_X1 = "x1"
    this.KEY_Y1 = "y1"
    this.KEY_X2 = "x2"
    this.KEY_Y2 = "y2"
    this.KEY_CX = "cx"
    this.KEY_CY = "cy"
    this.KEY_R = "r"
    this.KEY_X = PositionStrings.getInstance().X
    this.KEY_Y = PositionStrings.getInstance().Y
    this.ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON"
    this.ERROR_MISSING_KEY_PREFIX = "Missing key: "
    this.ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: "
    this.ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: "
    this.EMPTY_POINTS = PrimitiveIntUtil.getTwoDimensionalArrayInstance()
    this.SHAPE_SEPARATOR = newJArrayFromInts[int32]([1000, 1000])
    this.CIRCLE_SEGMENTS = 16
    discard

proc initSVGAsJSONSimpleLoader*(this: SVGAsJSONSimpleLoader) =
    this.initFieldsSVGAsJSONSimpleLoader()

proc newSVGAsJSONSimpleLoader*(): SVGAsJSONSimpleLoader =
    result = jnewNamed(SVGAsJSONSimpleLoader(), "org.allbinary.animation.SVGAsJSONSimpleLoader")
    initSVGAsJSONSimpleLoader(result)

proc getInstance*(t: typedesc[SVGAsJSONSimpleLoader]): SVGAsJSONSimpleLoader {.discardable.} =
        return SVGAsJSONSimpleLoader.instance

method load*(this: SVGAsJSONSimpleLoader, svgAsJson: string): JArray[JArray[int32]] {.base, discardable.} =
        if (jIsNil(svgAsJson)):
            return this.EMPTY_POINTS
        try:
            let root: JSONObject = newJSONObject(svgAsJson)
            let svgValue: JObject = root.opt(this.KEY_SVG)
            let svg: JSONObject = (if (jIsNil(svgValue)): root else: this.asObject(svgValue, this.KEY_SVG))
            let pointVector: BasicArrayList = newBasicArrayListD()
            let objectArray: JArray[JObject] = svg.keysAsArray()
            let size: int32 = objectArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    let key: string = jCastString(objectArray[index])
                    let value: JObject = svg.opt(key)
                    if this.shapeTypeFactory.KEY_LINE.equals(key):
                        this.addShapes(pointVector, value, this.shapeTypeFactory.LINE)
                        discard
                    elif this.shapeTypeFactory.equals(key):
                        this.addShapes(pointVector, value, this.shapeTypeFactory.CIRCLE)
                        discard
                    elif this.shapeTypeFactory.KEY_RECT.equals(key) or this.shapeTypeFactory.KEY_RECTANGLE.equals(key):
                        this.addShapes(pointVector, value, this.shapeTypeFactory.RECTANGLE)
            return this.toPoints(pointVector)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "JSONException"):
                let e = jexception
                raise newJException("IllegalArgumentException", this.ERROR_PARSE_SVG_JSON, e)
            else:
                raise jcaught

method addShapes*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, value: JObject, shapeType: ShapeType) {.base.} =
        if (value of JSONArray):
            let array: JSONArray = JSONArray(JObject(value))
            let size: int32 = array.length()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    this.addShape(pointVector, array.opt(index), shapeType)
        else:
            this.addShape(pointVector, value, shapeType)

method addShape*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, value: JObject, shapeType: ShapeType) {.base.} =
        let shape: JSONObject = this.asObject(value, shapeType.getName())
        if (jSame(shapeType, this.shapeTypeFactory.LINE)):
            this.addLine(pointVector, shape)
            discard
        elif (jSame(shapeType, this.shapeTypeFactory.CIRCLE)):
            this.addCircle(pointVector, shape)
            discard
        else:
            this.addRectangle(pointVector, shape)

method addLine*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, line: JSONObject) {.base.} =
        this.addPoint(pointVector, this.readInt(line, this.KEY_X1), this.readInt(line, this.KEY_Y1))
        this.addPoint(pointVector, this.readInt(line, this.KEY_X2), this.readInt(line, this.KEY_Y2))
        this.addSeparator(pointVector)

method addCircle*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, circle: JSONObject) {.base.} =
        let cx: int32 = this.readInt(circle, this.KEY_CX)
        let cy: int32 = this.readInt(circle, this.KEY_CY)
        let radius: int32 = this.readInt(circle, this.KEY_R)
        block:
            var index: int32 = 0
            while index <= this.CIRCLE_SEGMENTS:
                defer: index = index +% 1
                let angle: float64 = (Math.PI * 2.0 *% index) div this.CIRCLE_SEGMENTS
                let x: int32 = int32(jround(float64(float64(cx)) + (jcos(angle) * float64(float64(radius)))))
                let y: int32 = int32(jround(float64(float64(cy)) + (jsin(angle) * float64(float64(radius)))))
                this.addPoint(pointVector, x, y)
        this.addSeparator(pointVector)

method addRectangle*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, rectangle: JSONObject) {.base.} =
        let x: int32 = this.readInt(rectangle, this.KEY_X, 0)
        let y: int32 = this.readInt(rectangle, this.KEY_Y, 0)
        let width: int32 = this.readInt(rectangle, this.graphicsStrings.WIDTH)
        let height: int32 = this.readInt(rectangle, this.graphicsStrings.HEIGHT)
        this.addPoint(pointVector, x, y)
        this.addPoint(pointVector, x +% width, y)
        this.addPoint(pointVector, x +% width, y +% height)
        this.addPoint(pointVector, x, y +% height)
        this.addPoint(pointVector, x, y)
        this.addSeparator(pointVector)

method addPoint*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList, x: int32, y: int32) {.base.} =
        pointVector.add(newJArrayFrom[int32]([x, y]))

method addSeparator*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList) {.base.} =
        pointVector.add(newJArrayFrom[int32]([this.SHAPE_SEPARATOR[0], this.SHAPE_SEPARATOR[1]]))

method readInt*(this: SVGAsJSONSimpleLoader, anyType: JSONObject, key: string): int32 {.base, discardable.} =
        let value: JObject = anyType.get(key)
        if (jIsNil(value)):
            raise newJException("IllegalArgumentException", jstr(this.ERROR_MISSING_KEY_PREFIX) & jstr(key))
        return this.toInt(value, key)

method readInt*(this: SVGAsJSONSimpleLoader, anyType: JSONObject, key: string, defaultValue: int32): int32 {.base, discardable.} =
        try:
            if anyType.has(key):
                let value: JObject = anyType.get(key)
                return this.toInt(value, key)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
        return defaultValue

method toInt*(this: SVGAsJSONSimpleLoader, value: JObject, key: string): int32 {.base, discardable.} =
        if jIsNumber(value):
            return int32(jround((JObject(JObject(value))).doubleValue()))
        if (value of JBoxedString):
            return int32(jround(jParseDouble(jCastString(value))))
        raise newJException("IllegalArgumentException", jstr(this.ERROR_INVALID_NUMBER_PREFIX) & jstr(key))

method asObject*(this: SVGAsJSONSimpleLoader, value: JObject, name: string): JSONObject {.base, discardable.} =
        if (value of JSONObject):
            return JSONObject(JObject(value))
        raise newJException("IllegalArgumentException", jstr(this.ERROR_EXPECTED_OBJECT_PREFIX) & jstr(name))

method toPoints*(this: SVGAsJSONSimpleLoader, pointVector: BasicArrayList): JArray[JArray[int32]] {.base, discardable.} =
        if pointVector.size() == 0:
            return this.EMPTY_POINTS
        let points: JArray[JArray[int32]] = newJArrayOf[JArray[int32]](pointVector.size(), proc (): JArray[int32] = newJArray[int32](2, default(int32)))
        block:
            var index: int32 = 0
            while index < pointVector.size():
                defer: index = index +% 1
                let point: JArray[int32] = JArray[int32](pointVector.get(index))
                points[index] = point
        return points

proc main*(t: typedesc[SVGAsJSONSimpleLoader], args: JArray[string]) =
        let svgAsJson: string = jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr("{\"svg\": {\n") & jstr("    \"rect\": {\n")) & jstr("        \"width\": 20,\n")) & jstr("        \"fill\": \"#008c00\",\n")) & jstr("        \"height\": 20\n")) & jstr("    },\n")) & jstr("    \"xmlns\": \"http://www.w3.org/2000/svg\",\n")) & jstr("    \"width\": 20,\n")) & jstr("    \"height\": 20\n")) & jstr("}}\n")
        let points: JArray[JArray[int32]] = SVGAsJSONSimpleLoader.getInstance().load(svgAsJson)
        let stringBuilder: StringMaker = newStringMaker()
        let size: int32 = points.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let size2: int32 = points[index].length
                block:
                    var index2: int32 = 0
                    while index2 < size2:
                        defer: index2 = index2 +% 1
                        stringBuilder.appendint(int32(points[index][index2]))
                        stringBuilder.append(CommonSeps.getInstance().COMMA)
        echo jstr(stringBuilder.toString())

when defined(jStaticCheck):
    proc jStaticCheckSVGAsJSONSimpleLoader() {.used.} =
        discard SVGAsJSONSimpleLoader.getInstance()
        SVGAsJSONSimpleLoader.main(default(JArray[string]))
        discard SVGAsJSONSimpleLoader.instance


when defined(jClinits):
    proc jclinitSVGAsJSONSimpleLoader*() =
        discard SVGAsJSONSimpleLoader.instance


