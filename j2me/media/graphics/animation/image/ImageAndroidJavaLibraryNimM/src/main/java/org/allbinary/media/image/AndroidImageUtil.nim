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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import android/graphics/Bitmap as BitmapModule
export BitmapModule
import android/graphics/Matrix as MatrixModule
export MatrixModule
import android/graphics/Paint as PaintModule
export PaintModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule

type
    AndroidImageUtil* = ref object of JObject

proc newAndroidImageUtil*(): AndroidImageUtil
proc getInstance*(t: typedesc[AndroidImageUtil]): AndroidImageUtil {.discardable.}
method paintBitmap*(this: AndroidImageUtil, bitmap: Bitmap, originalBitmap: Bitmap, paint: Paint) {.base.}
method paint*(this: AndroidImageUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, paint: Paint) {.base.}
method rotate*(this: AndroidImageUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, matrix: Matrix, paint: Paint) {.base.}

import android/graphics/Canvas as CanvasModule
export CanvasModule
import android/graphics/Color as ColorModule
export ColorModule
import org/microemu/android/device/AndroidImageInterface as AndroidImageInterfaceModule
export AndroidImageInterfaceModule

var AndroidImageUtil_instanceValue: AndroidImageUtil
var AndroidImageUtil_instanceSet = false
var AndroidImageUtil_instanceFailed = false
proc instance*(t: typedesc[AndroidImageUtil]): AndroidImageUtil =
    if not AndroidImageUtil_instanceSet:
        AndroidImageUtil_instanceSet = true
        try:
            AndroidImageUtil_instanceValue = newAndroidImageUtil()
        except JException:
            AndroidImageUtil_instanceFailed = true
            raise
    elif AndroidImageUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidImageUtil")
    AndroidImageUtil_instanceValue


proc initAndroidImageUtil*(this: AndroidImageUtil) =
    discard

proc newAndroidImageUtil*(): AndroidImageUtil =
    result = jnewNamed(AndroidImageUtil(), "org.allbinary.media.image.AndroidImageUtil")
    initAndroidImageUtil(result)

proc getInstance*(t: typedesc[AndroidImageUtil]): AndroidImageUtil {.discardable.} =
        return AndroidImageUtil.instance

method paintBitmap*(this: AndroidImageUtil, bitmap: Bitmap, originalBitmap: Bitmap, paint: Paint) {.base.} =
        bitmap.eraseColor(Color.TRANSPARENT)
        let canvas: Canvas = newCanvas()
        canvas.setBitmap(bitmap)
        canvas.drawBitmap(originalBitmap, 0.0'f32, 0.0'f32, paint)

method paint*(this: AndroidImageUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, paint: Paint) {.base.} =
        let androidImage: AndroidImageInterface = AndroidImageInterface(JObject(image))
        androidImage.getBitmap().eraseColor(Color.TRANSPARENT)
        let canvas: Canvas = androidImage.getCanvas()
        let originalAndroidImage: AndroidImageInterface = AndroidImageInterface(JObject(originalImage))
        canvas.drawBitmap(originalAndroidImage.getBitmap(), 0.0'f32, 0.0'f32, paint)

method rotate*(this: AndroidImageUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, matrix: Matrix, paint: Paint) {.base.} =
        let androidImage: AndroidImageInterface = AndroidImageInterface(JObject(image))
        androidImage.getBitmap().eraseColor(Color.TRANSPARENT)
        let canvas: Canvas = androidImage.getCanvas()
        canvas.concat(matrix)
        let originalAndroidImage: AndroidImageInterface = AndroidImageInterface(JObject(originalImage))
        canvas.drawBitmap(originalAndroidImage.getBitmap(), 0.0'f32, 0.0'f32, paint)

when defined(jStaticCheck):
    proc jStaticCheckAndroidImageUtil() {.used.} =
        discard AndroidImageUtil.getInstance()
        discard AndroidImageUtil.instance


when defined(jClinits):
    proc jclinitAndroidImageUtil*() =
        discard AndroidImageUtil.instance


