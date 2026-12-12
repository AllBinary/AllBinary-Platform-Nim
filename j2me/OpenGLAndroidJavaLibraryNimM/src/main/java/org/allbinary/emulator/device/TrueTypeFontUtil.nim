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
import java/io/File as FileModule
export FileModule
import java/io/FileOutputStream as FileOutputStreamModule
export FileOutputStreamModule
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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/emulator/device/TrueTypeFontUtilBase as TrueTypeFontUtilBaseModule
export TrueTypeFontUtilBaseModule

#TTF
type
    TrueTypeFontUtil* = ref object of TrueTypeFontUtilBase
        logUtil*: LogUtil
        preResourceImageUtil*: PreResourceImageUtil
        realFontSize*: int32
        fontImage*: OpenGLESImage

proc newTrueTypeFontUtil*(): TrueTypeFontUtil
proc initTrueTypeFontUtil*(this: TrueTypeFontUtil)
proc getInstance*(t: typedesc[TrueTypeFontUtil]): TrueTypeFontUtil {.discardable.}
method saveFontAtlasAsFile*(this: TrueTypeFontUtil) {.base.}
method getFontBitmapGL*(this: TrueTypeFontUtil, gl: GL10, filename: string, cellSize: int32, basicColor: BasicColor): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method getFontWidths*(this: TrueTypeFontUtil, filename: string, fontSize: int32): JArray[int32] {.base, discardable.}

import android/graphics/Bitmap as BitmapModule
export BitmapModule
import android/graphics/Canvas as CanvasModule
export CanvasModule
import android/graphics/Paint as PaintModule
export PaintModule
import android/graphics/Rect as RectModule
export RectModule
import android/graphics/Typeface as TypefaceModule
export TypefaceModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/graphics/displayable/CanvasStrings as CanvasStringsModule
export CanvasStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/microemu/android/device/AndroidImageInterface as AndroidImageInterfaceModule
export AndroidImageInterfaceModule
import org/microemu/android/device/AndroidImmutableImage as AndroidImmutableImageModule
export AndroidImmutableImageModule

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
    this.logUtil = LogUtil.getInstance()
    this.preResourceImageUtil = PreResourceImageUtil.getInstance()
    this.realFontSize = 18
    this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE
    discard

proc getInstance*(t: typedesc[TrueTypeFontUtil]): TrueTypeFontUtil {.discardable.} =
        return TrueTypeFontUtil.instance

proc initTrueTypeFontUtil*(this: TrueTypeFontUtil) =
        initTrueTypeFontUtilBase(this, 1)
        this.initFieldsTrueTypeFontUtil()

proc newTrueTypeFontUtil*(): TrueTypeFontUtil =
    result = jnewNamed(TrueTypeFontUtil(), "org.allbinary.emulator.device.TrueTypeFontUtil")
    initTrueTypeFontUtil(result)

method saveFontAtlasAsFile*(this: TrueTypeFontUtil) {.base.} =
        try:
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            let file: JFile = ResourceUtil.getInstance().getContext().getFilesDir()
            let path: string = jstr(file.getAbsolutePath()) & jstr(CanvasStrings.getInstance().FONT_ATLAS)
            this.logUtil.putF(path, this, commonStrings.CONSTRUCTOR)
            let fos: FileOutputStream = newFileOutputStream(path)
            let bitmap: Bitmap = (AndroidImageInterface(JObject(this.fontImage.openGLBitmap.getImage()))).getBitmap()
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, fos)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e)

method getFontBitmapGL*(this: TrueTypeFontUtil, gl: GL10, filename: string, cellSize: int32, basicColor: BasicColor): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        if (jSame(this.fontImage, OpenGLESImage.NULL_OPENGL_IMAGE)):
            let cellsPerRow2: int32 = this.CELLS_PER_ROW *% 2
            let cellsPerRow3: int32 = this.CELLS_PER_ROW *% 3
            let cellsPerRow4: int32 = this.CELLS_PER_ROW *% 4
            let cellsPerRow5: int32 = this.CELLS_PER_ROW *% 5
            let cellsPerRow6: int32 = this.CELLS_PER_ROW *% 6
            let cellsPerRow7: int32 = this.CELLS_PER_ROW *% 7
            let typeface: Typeface = Typeface.DEFAULT
            let textureSize: int32 = this.getAsTextureSize(this.CELLS_PER_ROW *% cellSize)
            let bitmap: Bitmap = Bitmap.createBitmap(textureSize, textureSize, Bitmap.Config.ARGB_8888)
            let canvas: Canvas = newCanvas(bitmap)
            let paint: Paint = newPaint()
            paint.setTypeface(typeface)
            paint.setTextSize(float32(this.realFontSize))
            paint.setAlpha(int32(basicColor.alpha))
            paint.setColor(basicColor.intValue())
            var biggestHeight: int32 = 0
            let bounds: Rect = newRect()
            var x: int32 = 0
            var y: int32 = 0
            block:
                var index: int32 = 0
                while index < this.size:
                    defer: index = index +% 1
                    this.characterArray[0] = this.pattern.charAt(index)
                    paint.getTextBounds(this.characterArray, 0, 1, bounds)
                    this.U_characterWidth[index] = bounds.right
                    if bounds.bottom - bounds.top > biggestHeight:
                        biggestHeight = bounds.bottom - bounds.top
                    x = (index mod this.CELLS_PER_ROW) *% cellSize
                    x = x +% (ashr(cellSize, 1))
                    x = x -% (ashr(this.U_characterWidth[index], 1))
                    y = 0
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
                    canvas.drawText(this.characterArray, 0, 1, float32(x) - float32(3'f32), float32(y) - float32(6'f32), paint)
            canvas.save()
            let image: JQ_javax_microedition_lcdui_ImageModule.Image = AndroidImmutableImage.create(bitmap)
            this.fontImage = OpenGLESImage(JObject(this.preResourceImageUtil.encapsulate(image)))
            return this.fontImage
        else:
            return this.fontImage

method getFontWidths*(this: TrueTypeFontUtil, filename: string, fontSize: int32): JArray[int32] {.base, discardable.} =
        let typeface: Typeface = Typeface.DEFAULT
        let paint: Paint = newPaint()
        paint.setTypeface(typeface)
        paint.setTextSize(float32(fontSize))
        paint.setARGB(255, 255, 255, 255)
        let bounds: Rect = newRect()
        block:
            var index: int32 = 0
            while index < this.size:
                defer: index = index +% 1
                this.characterArray[0] = this.pattern.charAt(index)
                paint.getTextBounds(this.characterArray, 0, 1, bounds)
                if index < this.lastCapIndex:
                    if this.characterArray[0] == uint16(ord('1')):
                        this.U_characterWidth[index] = bounds.right +% 3
                        discard
                    elif this.characterArray[0] == uint16(ord('J')) or this.characterArray[0] == uint16(ord('V')) or this.characterArray[0] == uint16(ord('2')) or this.characterArray[0] == uint16(ord('9')) or this.characterArray[0] == uint16(ord('I')) or this.characterArray[0] == uint16(ord('N')) or this.characterArray[0] == uint16(ord('U')):
                        this.U_characterWidth[index] = bounds.right +% 1
                        discard
                    elif this.characterArray[0] == uint16(ord('4')) or this.characterArray[0] == uint16(ord('C')) or this.characterArray[0] == uint16(ord('E')) or this.characterArray[0] == uint16(ord('O')):
                        this.U_characterWidth[index] = bounds.right -% 2
                        discard
                    elif this.characterArray[0] == uint16(ord('B')) or this.characterArray[0] == uint16(ord('D')) or this.characterArray[0] == uint16(ord('G')) or this.characterArray[0] == uint16(ord('H')) or this.characterArray[0] == uint16(ord('T')) or this.characterArray[0] == uint16(ord('W')):
                        this.U_characterWidth[index] = bounds.right -% 3
                        discard
                    elif this.characterArray[0] == uint16(ord('A')) or this.characterArray[0] == uint16(ord('Q')) or this.characterArray[0] == uint16(ord('R')):
                        this.U_characterWidth[index] = bounds.right -% 5
                        discard
                    elif this.characterArray[0] == uint16(ord('M')):
                        this.U_characterWidth[index] = bounds.right -% 6
                        discard
                    elif this.characterArray[0] == uint16(ord('m')):
                        this.U_characterWidth[index] = bounds.right -% 8
                        discard
                    else:
                        this.U_characterWidth[index] = bounds.right
                else:
                    if this.characterArray[0] == uint16(ord(' ')):
                        this.U_characterWidth[index] = bounds.right +% 10
                        discard
                    elif this.characterArray[0] == uint16(ord('l')) or this.characterArray[0] == uint16(ord('i')) or this.characterArray[0] == uint16(ord('j')) or this.characterArray[0] == uint16(ord('.')) or this.characterArray[0] == uint16(ord('!')) or this.characterArray[0] == uint16(ord('|')):
                        this.U_characterWidth[index] = bounds.right +% 6
                        discard
                    elif this.characterArray[0] == uint16(ord('f')) or this.characterArray[0] == uint16(ord('t')) or this.characterArray[0] == uint16(ord('u')) or this.characterArray[0] == uint16(ord('v')):
                        this.U_characterWidth[index] = bounds.right +% 1
                        discard
                    elif this.characterArray[0] == uint16(ord('r')):
                        this.U_characterWidth[index] = bounds.right +% 2
                        discard
                    elif this.characterArray[0] == uint16(ord('a')) or this.characterArray[0] == uint16(ord('b')) or this.characterArray[0] == uint16(ord('g')) or this.characterArray[0] == uint16(ord('u')):
                        this.U_characterWidth[index] = bounds.right -% 1
                        discard
                    elif this.characterArray[0] == uint16(ord('o')) or this.characterArray[0] == uint16(ord('e')):
                        this.U_characterWidth[index] = bounds.right -% 2
                        discard
                    elif this.characterArray[0] == uint16(ord('m')):
                        this.U_characterWidth[index] = bounds.right -% 7
                        discard
                    else:
                        this.U_characterWidth[index] = bounds.right
        this.U_characterWidth[0] = (ashr(fontSize, 1)) -% 2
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

