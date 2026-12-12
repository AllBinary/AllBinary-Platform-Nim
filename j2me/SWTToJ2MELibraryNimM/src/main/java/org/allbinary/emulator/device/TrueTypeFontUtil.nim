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
# package org.allbinary.emulator.device

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/image/PreResourceImageUtil as PreResourceImageUtilModule
export PreResourceImageUtilModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/emulator/device/TrueTypeFontUtilBase as TrueTypeFontUtilBaseModule
export TrueTypeFontUtilBaseModule

#TTF
type
    TrueTypeFontUtil* = ref object of TrueTypeFontUtilBase
        preResourceImageUtil*: PreResourceImageUtil
        widthFloatArray*: JArray[float32]
        fontImage*: OpenGLESImage
        widthScale*: float32

proc newTrueTypeFontUtil*(): TrueTypeFontUtil
proc initTrueTypeFontUtil*(this: TrueTypeFontUtil)
proc getInstance*(t: typedesc[TrueTypeFontUtil]): TrueTypeFontUtil {.discardable.}
method getFontBitmapGL*(this: TrueTypeFontUtil, gl: GL10, filename: string, cellSize: int32, basicColor: BasicColor): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method saveFontAtlasAsFile*(this: TrueTypeFontUtil) {.base.}
method getFontBitmap*(this: TrueTypeFontUtil, filename: string, cellSize: int32, basicColor: BasicColor): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method getFontWidths*(this: TrueTypeFontUtil, filename: string, fontSize: int32): JArray[int32] {.base, discardable.}

import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/eclipse/swt/SWT as SWTModule
export SWTModule
import org/eclipse/swt/graphics/ImageData as ImageDataModule
export ImageDataModule
import org/eclipse/swt/graphics/ImageLoader as ImageLoaderModule
export ImageLoaderModule
import org/eclipse/swt/graphics/PaletteData as PaletteDataModule
export PaletteDataModule
import org/allbinary/AvianUtil as AvianUtilModule
export AvianUtilModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/Rectangle as JQ_org_allbinary_graphics_RectangleModule
export JQ_org_allbinary_graphics_RectangleModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/displayable/CanvasStrings as CanvasStringsModule
export CanvasStringsModule
import org/allbinary/graphics/opengles/OpenGLCapabilities as OpenGLCapabilitiesModule
export OpenGLCapabilitiesModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var TrueTypeFontUtil_instanceValue: TrueTypeFontUtil
var TrueTypeFontUtil_instanceSet = false
var TrueTypeFontUtil_instanceFailed = false
proc instance*(t: typedesc[TrueTypeFontUtil]): TrueTypeFontUtil =
    if not TrueTypeFontUtil_instanceSet:
        TrueTypeFontUtil_instanceSet = true
        try:
            TrueTypeFontUtil_instanceValue = newTrueTypeFontUtil()
        except JException:
            TrueTypeFontUtil_instanceFailed = true
            raise
    elif TrueTypeFontUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TrueTypeFontUtil")
    TrueTypeFontUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTrueTypeFontUtil(this: TrueTypeFontUtil) =
    this.preResourceImageUtil = PreResourceImageUtil.getInstance()
    
    this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE
    
    discard

proc getInstance*(t: typedesc[TrueTypeFontUtil]): TrueTypeFontUtil {.discardable.} =
        return TrueTypeFontUtil.instance

proc initTrueTypeFontUtil*(this: TrueTypeFontUtil) =
        initTrueTypeFontUtilBase(this, 2)
        this.initFieldsTrueTypeFontUtil()
        if AvianUtil.isAvian():
            this.widthFloatArray = newJArrayFrom[float32]([1504.0'f32, 967.0'f32, 527.0'f32, 961.0'f32, 957.0'f32, 1087.0'f32, 920.0'f32, 954.0'f32, 973.0'f32, 961.0'f32, 955.0'f32, 1296.0'f32, 1013.0'f32, 1106.0'f32, 1167.0'f32, 815.0'f32, 815.0'f32, 1216.0'f32, 1110.0'f32, 170.0'f32, 520.0'f32, 1056.0'f32, 815.0'f32, 1448.0'f32, 1142.0'f32, 1345.0'f32, 927.0'f32, 1345.0'f32, 1030.0'f32, 920.0'f32, 1096.0'f32, 1119.0'f32, 1219.0'f32, 1841.0'f32, 1166.0'f32, 1147.0'f32, 1005.0'f32, 879.0'f32, 965.0'f32, 792.0'f32, 964.0'f32, 927.0'f32, 753.0'f32, 1034.0'f32, 916.0'f32, 196.0'f32, 469.0'f32, 877.0'f32, 166.0'f32, 1563.0'f32, 916.0'f32, 1007.0'f32, 965.0'f32, 964.0'f32, 631.0'f32, 777.0'f32, 649.0'f32, 917.0'f32, 1026.0'f32, 1548.0'f32, 993.0'f32, 1028.0'f32, 795.0'f32, 241.0'f32, 798.0'f32, 241.0'f32, 905.0'f32, 1477.0'f32, 393.0'f32, 961.0'f32, 961.0'f32, 961.0'f32, 961.0'f32, 555.0'f32, 1029.0'f32, 1010.0'f32, 1378.0'f32, 952.0'f32, 952.0'f32, 952.0'f32, 952.0'f32, 463.0'f32, 463.0'f32, 926.0'f32, 961.0'f32, 491.0'f32, 930.0'f32, 457.0'f32, 457.0'f32, 644.0'f32, 643.0'f32, 326.0'f32, 186.0'f32, 1219.0'f32, 241.0'f32, 1599.0'f32, 961.0'f32, 302.0'f32, 711.0'f32, 961.0'f32, 961.0'f32, 710.0'f32, 141.0'f32, 1504.0'f32, 1504.0'f32, 1504.0'f32, 1504.0'f32, 1504.0'f32, 1504.0'f32, 1504.0'f32, 1504.0'f32])
            discard
        else:
            this.widthFloatArray = newJArrayFrom[float32]([1504.0'f32, 967.0'f32, 527.0'f32, 961.0'f32, 957.0'f32, 1087.0'f32, 920.0'f32, 954.0'f32, 973.0'f32, 961.0'f32, 955.0'f32, 1296.0'f32, 1013.0'f32, 1106.0'f32, 1167.0'f32, 815.0'f32, 815.0'f32, 1216.0'f32, 1110.0'f32, 170.0'f32, 520.0'f32, 1056.0'f32, 815.0'f32, 1448.0'f32, 1142.0'f32, 1345.0'f32, 927.0'f32, 1345.0'f32, 1030.0'f32, 920.0'f32, 1096.0'f32, 1119.0'f32, 1219.0'f32, 1841.0'f32, 1166.0'f32, 1147.0'f32, 1005.0'f32, 879.0'f32, 965.0'f32, 792.0'f32, 964.0'f32, 927.0'f32, 753.0'f32, 1034.0'f32, 916.0'f32, 196.0'f32, 469.0'f32, 877.0'f32, 166.0'f32, 1563.0'f32, 916.0'f32, 1007.0'f32, 965.0'f32, 964.0'f32, 631.0'f32, 777.0'f32, 649.0'f32, 917.0'f32, 1026.0'f32, 1548.0'f32, 993.0'f32, 1028.0'f32, 795.0'f32, 241.0'f32, 798.0'f32, 241.0'f32, 905.0'f32, 1477.0'f32, 393.0'f32, 961.0'f32, 555.0'f32, 1029.0'f32, 1010.0'f32, 1378.0'f32, 952.0'f32, 463.0'f32, 463.0'f32, 926.0'f32, 961.0'f32, 491.0'f32, 930.0'f32, 457.0'f32, 457.0'f32, 644.0'f32, 643.0'f32, 326.0'f32, 186.0'f32, 1219.0'f32, 241.0'f32, 1599.0'f32, 961.0'f32, 302.0'f32, 711.0'f32, 961.0'f32, 961.0'f32, 710.0'f32, 141.0'f32, 1504.0'f32, 1504.0'f32])
        this.widthScale = (if (this.scale == 2): 1.2'f32 else: 1.0'f32)

proc newTrueTypeFontUtil*(): TrueTypeFontUtil =
    result = jnewNamed(TrueTypeFontUtil(), "org.allbinary.emulator.device.TrueTypeFontUtil")
    initTrueTypeFontUtil(result)

method getFontBitmapGL*(this: TrueTypeFontUtil, gl: GL10, filename: string, cellSize: int32, basicColor: BasicColor): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        try:
            if (jSame(this.fontImage, OpenGLESImage.NULL_OPENGL_IMAGE)):
                let canvasStrings: CanvasStrings = CanvasStrings.getInstance()
                let openGLCapabilities: OpenGLCapabilities = OpenGLCapabilities.getInstance()
                if openGLCapabilities.isTextureSizeValid(1024) and this.scale == 2:
                    let FONT_ATLAS_1024: string = "/font_1024.png"
                    let image: JQ_javax_microedition_lcdui_ImageModule.Image = JQ_javax_microedition_lcdui_ImageModule.Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_1024))
                    image.setName(canvasStrings.FONT_ATLAS)
                    this.fontImage = OpenGLESImage(JObject(this.preResourceImageUtil.encapsulate(image)))
                    discard
                elif openGLCapabilities.isTextureSizeValid(512):
                    let FONT_ATLAS_512: string = "/font_512.png"
                    let image: JQ_javax_microedition_lcdui_ImageModule.Image = JQ_javax_microedition_lcdui_ImageModule.Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512))
                    image.setName(canvasStrings.FONT_ATLAS)
                    this.fontImage = OpenGLESImage(JObject(this.preResourceImageUtil.encapsulate(image)))
                    discard
                else:
                    let FONT_ATLAS_512: string = "/font_512.png"
                    let image: JQ_javax_microedition_lcdui_ImageModule.Image = JQ_javax_microedition_lcdui_ImageModule.Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512))
                    image.setName(canvasStrings.FONT_ATLAS)
                    this.fontImage = OpenGLESImage(JObject(this.preResourceImageUtil.encapsulate(image)))
                return this.fontImage
            else:
                return this.fontImage
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e)
            raise newJException("RuntimeException", "")

method saveFontAtlasAsFile*(this: TrueTypeFontUtil) {.base.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.getFontBitmap(nil, this.cellSize, BasicColorFactory.getInstance().WHITE)
        let imageLoader: ImageLoader = newImageLoader()
        let width: int32 = image.getWidth()
        let height: int32 = image.getHeight()
        let pixels: JArray[int32] = newJArray[int32](width *% height, default(int32))
        image.getRGB(pixels, 0, width, 0, 0, width, height)
        let imageData: ImageData = newImageData(width, height, 32, newPaletteData(0xFF0000, 0xFF00, 0xFF))
        block:
            var index: int32 = 0
            while index < pixels.length:
                defer: index = index +% 1
                pixels[index] = pixels[index] and 0xFFFFFF
        block:
            var row: int32 = 0
            while row < height:
                defer: row = row +% 1
                imageData.setPixels(0, row, width, pixels, row *% width)
        imageData.transparentPixel = imageData.getPixel(0, 0)
        imageLoader.data = newJArrayFromRefs[ImageData](imageData)
        imageLoader.save(jstr(CommonSeps.getInstance().PERIOD) & jstr(CanvasStrings.getInstance().FONT_ATLAS), SWT.IMAGE_PNG)

method getFontBitmap*(this: TrueTypeFontUtil, filename: string, cellSize: int32, basicColor: BasicColor): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let cellsPerRow2: int32 = this.CELLS_PER_ROW *% 2
        let cellsPerRow3: int32 = this.CELLS_PER_ROW *% 3
        let cellsPerRow4: int32 = this.CELLS_PER_ROW *% 4
        let cellsPerRow5: int32 = this.CELLS_PER_ROW *% 5
        let cellsPerRow6: int32 = this.CELLS_PER_ROW *% 6
        let cellsPerRow7: int32 = this.CELLS_PER_ROW *% 7
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = Image.createImageWH(this.textureSize, this.textureSize)
        let graphics: Graphics = image.getGraphics()
        graphics.setColor(basicColor.intValue())
        var biggestHeight: int32 = 0
        let bounds: JQ_org_allbinary_graphics_RectangleModule.Rectangle = JQ_org_allbinary_graphics_RectangleModule.newRectangle(PointFactory.getInstance().createXY(0, 0), cellSize, cellSize)
        var x: int32 = 0
        var y: int32 = 0
        block:
            var index: int32 = 0
            while index < this.size:
                defer: index = index +% 1
                this.characterArray[0] = this.pattern.charAt(index)
                this.U_characterWidth[index] = bounds.getMaxX()
                if bounds.getMaxY() -% bounds.getPoint().getX() > biggestHeight:
                    biggestHeight = bounds.getMaxY() -% bounds.getPoint().getX()
                x = (index mod this.CELLS_PER_ROW) *% cellSize
                x = x +% (ashr(cellSize, 1))
                x = x -% (ashr(this.U_characterWidth[index], 1))
                y = -(ashr(cellSize, 1))
                if index >= this.CELLS_PER_ROW:
                    y = y +% cellSize
                if index >= cellsPerRow2:
                    y = y +% cellSize
                if index >= cellsPerRow3:
                    y = y +% cellSize
                if index >= cellsPerRow4:
                    y = y +% cellSize
                if index >= cellsPerRow5:
                    y = y +% cellSize
                if index >= cellsPerRow6:
                    y = y +% cellSize
                if index >= cellsPerRow7:
                    y = y +% cellSize
                y = y +% cellSize
                y = y -% (ashr(cellSize, 2))
                graphics.drawChar(this.characterArray[0], x, y, 0)
        return image

method getFontWidths*(this: TrueTypeFontUtil, filename: string, fontSize: int32): JArray[int32] {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        block:
            var index: int32 = 0
            while index < this.size:
                defer: index = index +% 1
                this.characterArray[0] = this.pattern.charAt(index)
                if this.characterArray[0] == uint16(ord(' ')):
                    this.U_characterWidth[index] = (fontSize div 4)
                    discard
                else:
                    let shortPatternIndex: int32 = this.shortPattern.indexOf(this.characterArray[0])
                    let w: int32 = jToInt32(float64((this.widthFloatArray[shortPatternIndex] / float32(75'f32)))) +% 19
                    this.U_characterWidth[index] = w
                    if this.characterArray[0] == uint16(ord('.')) or this.characterArray[0] == uint16(ord('1')):
                        this.U_characterWidth[index] = this.U_characterWidth[index] + 4
                    if this.characterArray[0] >= uint16(ord('a')) and this.characterArray[0] < uint16(ord('k')):
                        this.U_characterWidth[index] = this.U_characterWidth[index] - 2
                    if this.characterArray[0] >= uint16(ord('k')) and this.characterArray[0] < uint16(ord('v')):
                        this.U_characterWidth[index] = this.U_characterWidth[index] - 4
                    if this.characterArray[0] >= uint16(ord('v')) and this.characterArray[0] < uint16(ord('z')):
                        this.U_characterWidth[index] = this.U_characterWidth[index] - 8
                    if this.characterArray[0] == uint16(ord('D')):
                        this.U_characterWidth[index] = this.U_characterWidth[index] - 4
                    if this.characterArray[0] >= uint16(ord('A')) and this.characterArray[0] <= uint16(ord('Z')):
                        this.U_characterWidth[index] = this.U_characterWidth[index] - 2
                this.U_characterWidth[index] = int32((this.U_characterWidth[index] * this.widthScale))
        return this.U_characterWidth

when defined(jStaticCheck):
    proc jStaticCheckTrueTypeFontUtil() {.used.} =
        discard TrueTypeFontUtil.getInstance()
        discard TrueTypeFontUtil.instance


when defined(jClinits):
    proc jclinitTrueTypeFontUtil*() =
        discard TrueTypeFontUtil.instance


when declared(newTrueTypeFontUtilHook0):
    newTrueTypeFontUtilHook0 = proc (): TrueTypeFontUtilBase = newTrueTypeFontUtil()

