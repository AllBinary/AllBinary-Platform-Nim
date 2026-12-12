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
import org/eclipse/swt/widgets/Canvas as JQ_org_eclipse_swt_widgets_CanvasModule
export JQ_org_eclipse_swt_widgets_CanvasModule
import org/eclipse/swt/widgets/Composite as CompositeModule
export CompositeModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/eclipse/swt/graphics/Image as JQ_org_eclipse_swt_graphics_ImageModule
export JQ_org_eclipse_swt_graphics_ImageModule
import org/allbinary/media/image/ImageUtil_Anon_drawTransformedImage_1 as ImageUtil_Anon_drawTransformedImage_1Module
export ImageUtil_Anon_drawTransformedImage_1Module

type
    ImageUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        IIOIMAGE_POOL_NAME*: string
        CREATE_BUFFERED_IMAGE*: string

proc newImageUtil*(): ImageUtil
proc initImageUtil*(this: ImageUtil)
proc getInstance*(t: typedesc[ImageUtil]): ImageUtil {.discardable.}
method create*(this: ImageUtil, width: int32, height: int32): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.}
method createBufferedImage*(this: ImageUtil, bufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image], percent: int32, scale: bool): JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] {.base, discardable.}
method createBufferedImage2*(this: ImageUtil, bufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image], percent: float32, scale: bool): JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] {.base, discardable.}
method createBufferedImage3*(this: ImageUtil, bufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image], width: int32, height: int32, scale: bool): JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] {.base, discardable.}
method createBufferedImage4*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image, newWidth: int32, newHeight: int32): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.}
method createBufferedImage5*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image, newWidth: int32, newHeight: int32, scale: bool): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.}
method createBufferedImage6*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image, newWidth: int32, newHeight: int32, scale: bool, allowTranslate: bool): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.}
method drawTransformedImage*(this: ImageUtil, image: JQ_org_eclipse_swt_graphics_ImageModule.Image, parent: Composite, dx: int32, dy: int32, width: int32, height: int32): JQ_org_eclipse_swt_widgets_CanvasModule.Canvas {.base, discardable.}
method toString*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image): string {.base, discardable.}

import org/eclipse/swt/SWT as SWTModule
export SWTModule
import org/eclipse/swt/graphics/GC as GCModule
export GCModule
import org/eclipse/swt/graphics/ImageData as ImageDataModule
export ImageDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/eclipse/swt/events/PaintEvent as JQ_org_eclipse_swt_events_PaintEventModule
export JQ_org_eclipse_swt_events_PaintEventModule
import org/eclipse/swt/events/PaintListener as PaintListenerModule
export PaintListenerModule
import org/eclipse/swt/graphics/Transform as TransformModule
export TransformModule
import org/eclipse/swt/widgets/Display as JQ_org_eclipse_swt_widgets_DisplayModule
export JQ_org_eclipse_swt_widgets_DisplayModule
import org/microemu/app/BareMain as BareMainModule
export BareMainModule

var ImageUtil_instanceValue: ImageUtil
var ImageUtil_instanceSet = false
var ImageUtil_instanceFailed = false
proc instance*(t: typedesc[ImageUtil]): ImageUtil =
    if not ImageUtil_instanceSet:
        ImageUtil_instanceSet = true
        try:
            ImageUtil_instanceValue = newImageUtil()
        except JException:
            ImageUtil_instanceFailed = true
            raise
    elif ImageUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageUtil")
    ImageUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageUtil(this: ImageUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME"
    this.CREATE_BUFFERED_IMAGE = "createBufferedImage"
    discard

proc getInstance*(t: typedesc[ImageUtil]): ImageUtil {.discardable.} =
        return ImageUtil.instance

proc initImageUtil*(this: ImageUtil) =
        this.initFieldsImageUtil()
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)

proc newImageUtil*(): ImageUtil =
    result = jnewNamed(ImageUtil(), "org.allbinary.media.image.ImageUtil")
    initImageUtil(result)

method create*(this: ImageUtil, width: int32, height: int32): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.} =
        let display: JQ_org_eclipse_swt_widgets_DisplayModule.Display = BareMain.shell.getDisplay()
        return JQ_org_eclipse_swt_graphics_ImageModule.newImage(display, width, height)

method createBufferedImage*(this: ImageUtil, bufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image], percent: int32, scale: bool): JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] {.base, discardable.} =
        let size: int32 = bufferedImageArray.length
        let scaledBufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] = newJArray[JQ_org_eclipse_swt_graphics_ImageModule.Image](size, default(JQ_org_eclipse_swt_graphics_ImageModule.Image))
        var bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = nil
        var imageData: ImageData = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                bufferedImage = bufferedImageArray[index]
                imageData = bufferedImage.getImageData()
                let newWidth: int32 = (imageData.width *% percent div 100)
                let newHeight: int32 = (imageData.height *% percent div 100)
                scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
        return scaledBufferedImageArray

method createBufferedImage2*(this: ImageUtil, bufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image], percent: float32, scale: bool): JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] {.base, discardable.} =
        let size: int32 = bufferedImageArray.length
        let scaledBufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] = newJArray[JQ_org_eclipse_swt_graphics_ImageModule.Image](size, default(JQ_org_eclipse_swt_graphics_ImageModule.Image))
        var bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = nil
        var imageData: ImageData = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                bufferedImage = bufferedImageArray[index]
                imageData = bufferedImage.getImageData()
                let newWidth: int32 = jToInt32(float64((float32(float32(imageData.width)) * percent)))
                let newHeight: int32 = jToInt32(float64((float32(float32(imageData.height)) * percent)))
                scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
        return scaledBufferedImageArray

method createBufferedImage3*(this: ImageUtil, bufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image], width: int32, height: int32, scale: bool): JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] {.base, discardable.} =
        let size: int32 = bufferedImageArray.length
        let scaledBufferedImageArray: JArray[JQ_org_eclipse_swt_graphics_ImageModule.Image] = newJArray[JQ_org_eclipse_swt_graphics_ImageModule.Image](size, default(JQ_org_eclipse_swt_graphics_ImageModule.Image))
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImageArray[index], width, height, scale)
        return scaledBufferedImageArray

method createBufferedImage4*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image, newWidth: int32, newHeight: int32): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.} =
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true)

method createBufferedImage5*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image, newWidth: int32, newHeight: int32, scale: bool): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.} =
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false)

method createBufferedImage6*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image, newWidth: int32, newHeight: int32, scale: bool, allowTranslate: bool): JQ_org_eclipse_swt_graphics_ImageModule.Image {.base, discardable.} =
        let imageData: ImageData = bufferedImage.getImageData()
        let width: float32 = float32(imageData.width)
        let height: float32 = float32(imageData.height)
        let d_newWidth: float32 = float32(newWidth)
        let d_newHeight: float32 = float32(newHeight)
        let widthRatio: float32 = d_newWidth / width
        let heightRatio: float32 = d_newHeight / height
        var ratioX: float32 = 1.0'f32
        var ratioY: float32 = 1.0'f32
        if scale:
            ratioX = widthRatio
            ratioY = heightRatio
        this.logUtil.putF(newStringMaker().appendfloat(width).append(this.commonSeps.FORWARD_SLASH).appendfloat(height).append(this.commonSeps.COLON).appendint(newWidth).append(this.commonSeps.FORWARD_SLASH).appendint(newHeight).append(this.commonSeps.COLON).appendfloat(widthRatio).append(this.commonSeps.FORWARD_SLASH).appendfloat(heightRatio).toString(), this, this.CREATE_BUFFERED_IMAGE)
        var dx: float32 = 0'f32
        var dy: float32 = 0'f32
        if (not scale) and allowTranslate:
            dx = (float32(float32(newWidth)) - width) / float32(2'f32)
            dy = (float32(float32(newHeight)) - height) / float32(2'f32)
            this.logUtil.putF(newStringMaker().append("Translate dx: ").appendfloat(dx).append(" dy: ").appendfloat(dy).toString(), this, this.CREATE_BUFFERED_IMAGE)
        let newBufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = JQ_org_eclipse_swt_graphics_ImageModule.newImage(BareMain.shell.getDisplay(), newWidth, newHeight)
        let gc: GC = newGC(newBufferedImage)
        let affineTransform: Transform = newTransform(gc.getDevice())
        affineTransform.scale(ratioX, ratioY)
        affineTransform.translate(dx, dy)
        gc.setTransform(affineTransform)
        gc.setAntialias(SWT.ON)
        gc.setInterpolation(SWT.HIGH)
        gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight)
        gc.dispose()
        return newBufferedImage

method drawTransformedImage*(this: ImageUtil, image: JQ_org_eclipse_swt_graphics_ImageModule.Image, parent: Composite, dx: int32, dy: int32, width: int32, height: int32): JQ_org_eclipse_swt_widgets_CanvasModule.Canvas {.base, discardable.} =
        let imageCanvas: JQ_org_eclipse_swt_widgets_CanvasModule.Canvas = JQ_org_eclipse_swt_widgets_CanvasModule.newCanvas(parent, SWT.NONE)
        imageCanvas.addPaintListener(newImageUtil_Anon_drawTransformedImage_1(dx, dy, image, width, height))
        return imageCanvas

method toString*(this: ImageUtil, bufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image): string {.base, discardable.} =
        let commonLabels: CommonLabels = CommonLabels.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        let imageData: ImageData = bufferedImage.getImageData()
        stringBuffer.append(" org.eclipse.swt.graphics.Image: ")
        stringBuffer.append(commonLabels.WIDTH_LABEL)
        stringBuffer.appendint(imageData.width)
        stringBuffer.append(commonLabels.HEIGHT_LABEL)
        stringBuffer.appendint(imageData.height)
        stringBuffer.append(" Type: ")
        stringBuffer.appendint(int32(imageData.`type`))
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckImageUtil() {.used.} =
        discard ImageUtil.getInstance()
        discard ImageUtil.instance


when defined(jClinits):
    proc jclinitImageUtil*() =
        discard ImageUtil.instance


