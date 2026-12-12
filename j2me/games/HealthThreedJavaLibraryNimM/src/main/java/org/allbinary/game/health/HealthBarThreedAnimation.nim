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
# package org.allbinary.game.health

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import min3d/objectPrimitives/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/graphics/threed/min3d/renderer/Object3dProcessor as Object3dProcessorModule
export Object3dProcessorModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/game/health/HealthBarAnimation as HealthBarAnimationModule
export HealthBarAnimationModule

type
    HealthBarThreedAnimation* = ref object of HealthBarAnimation
        rectangle*: Rectangle
        basicColorFactoryOfHealthBarThreedAnimation*: BasicColorFactory
        object3dProcessor*: Object3dProcessor

proc newHealthBarThreedAnimation*(layerInterface: AllBinaryLayer, location: int32): HealthBarThreedAnimation
proc initHealthBarThreedAnimation*(this: HealthBarThreedAnimation, layerInterface: AllBinaryLayer, location: int32)
method updateColor*(this: HealthBarThreedAnimation) {.base.}
method updateSize*(this: HealthBarThreedAnimation) {.base.}
method onHealthChange*(this: HealthBarThreedAnimation, newX2: int32)
method paintThreedXYZ*(this: HealthBarThreedAnimation, graphics: Graphics, x: int32, y: int32, z: int32)

import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import min3d/core/ColorBufferList as ColorBufferListModule
export ColorBufferListModule
import min3d/core/Number3dBufferList as Number3dBufferListModule
export Number3dBufferListModule
import min3d/vos/Number3d as Number3dModule
export Number3dModule
import org/allbinary/device/OpenGLESGraphics as OpenGLESGraphicsModule
export OpenGLESGraphicsModule
import org/allbinary/graphics/threed/min3d/renderer/Object3dProcessorUtil as Object3dProcessorUtilModule
export Object3dProcessorUtilModule
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule


# Java field initializers run after the base initializer
proc initFieldsHealthBarThreedAnimation(this: HealthBarThreedAnimation) =
    
    this.basicColorFactoryOfHealthBarThreedAnimation = BasicColorFactory.getInstance()
    this.object3dProcessor = Object3dProcessorUtil.getInstance().getInstanceObject3dProcessor()
    discard

proc initHealthBarThreedAnimation*(this: HealthBarThreedAnimation, layerInterface: AllBinaryLayer, location: int32) =
        initHealthBarAnimation(this, layerInterface, location)
        this.initFieldsHealthBarThreedAnimation()
        this.basicColor = this.basicColorFactoryOfHealthBarThreedAnimation.GREEN
        this.colorP = this.basicColor.intValue()
        this.rectangle = newRectangle(0, 0, 1, 1, this.basicColor)
        this.rectangle.setDoubleSidedEnabled(true)
        this.rectangle.setNormalsEnabled(false)
        this.rectangle.setTexturesEnabled(false)

proc newHealthBarThreedAnimation*(layerInterface: AllBinaryLayer, location: int32): HealthBarThreedAnimation =
    result = jnewNamed(HealthBarThreedAnimation(), "org.allbinary.game.health.HealthBarThreedAnimation")
    initHealthBarThreedAnimation(result, layerInterface, location)

method updateColor*(this: HealthBarThreedAnimation) {.base.} =
        var colorBufferList: ColorBufferList = this.rectangle.getVertices().getColor4BufferList()
        var size: int32 = colorBufferList.size()
        block:
            var index: int32 = size
            while jPreDecrement(index) >= 0:
                colorBufferList.set(index, this.basicColor)

method updateSize*(this: HealthBarThreedAnimation) {.base.} =
        let number3dBufferList: Number3dBufferList = this.rectangle.getVertices().getPointsOnFacesNumber3dBufferList()
        var width: int32 = this.x2
        var height: int32 = this.thickness *% 2
        var segsH: int32 = 1
        var segsW: int32 = 1
        var row: int32 = 0
        var col: int32 = 0
        var w: float32 = float32(width div segsW)
        var h: float32 = float32(height div segsH)
        var width5: float32 = float32(float32(width)) / 2.0'f32
        var height5: float32 = float32(float32(height)) / 2.0'f32
        var index: int32 = 0
        block:
            row = 0
            while row <= segsH:
                defer: row = row +% 1
                block:
                    col = 0
                    while col <= segsW:
                        defer: col = col +% 1
                        number3dBufferList.set(jPostIncrement(index), float32(col) * w - width5, float32(row) * h - height5, 0.0'f32)

method onHealthChange*(this: HealthBarThreedAnimation, newX2: int32) =
        jSuperStatement(procCall(HealthBarAnimation(this).onHealthChange(newX2)))
        this.updateColor()
        this.updateSize()

method paintThreedXYZ*(this: HealthBarThreedAnimation, graphics: Graphics, x: int32, y: int32, z: int32) =
        let openGLESGraphics: OpenGLESGraphics = OpenGLESGraphics(JObject(graphics))
        let gl: GL10 = openGLESGraphics.getGl10()
        let viewPosition: ViewPositionBase = this.allbinaryLayer.getViewPosition()
        let positionNumber3d: Number3d = this.rectangle.getPosition()
        positionNumber3d.x = jToInt32(float64(-(float32(viewPosition.getX()))))
        positionNumber3d.z = jToInt32(float64(-(float32(viewPosition.getY()))))
        positionNumber3d.y = viewPosition.getZ() +% this.allbinaryLayer.getHeight()
        this.object3dProcessor.drawObject(gl, this.rectangle)

when declared(newHealthBarThreedAnimationHook2):
    newHealthBarThreedAnimationHook2 = proc (layerInterface: AllBinaryLayer, location: int32): HealthBarAnimation = newHealthBarThreedAnimation(layerInterface, location)

