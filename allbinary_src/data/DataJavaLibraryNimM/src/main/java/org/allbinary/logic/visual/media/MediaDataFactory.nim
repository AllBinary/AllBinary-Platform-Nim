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
# package org.allbinary.logic.visual.media

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/visual/media/MediaData as MediaDataModule
export MediaDataModule

type
    MediaDataFactory* = ref object of JObject
        AVI*: MediaData
        BMP*: MediaData
        CEL*: MediaData
        FITS*: MediaData
        FLI*: MediaData
        GBR*: MediaData
        GIF*: MediaData
        GIH*: MediaData
        JPG*: MediaData
        PIX*: MediaData
        PNG*: MediaData
        PNM*: MediaData
        PSD*: MediaData
        PSP*: MediaData
        PS*: MediaData
        SGI*: MediaData
        SWF*: MediaData
        TGA*: MediaData
        TIFF*: MediaData
        WMF*: MediaData

proc newMediaDataFactory*(): MediaDataFactory
proc getInstance*(t: typedesc[MediaDataFactory]): MediaDataFactory {.discardable.}


var MediaDataFactory_instanceValue: MediaDataFactory
var MediaDataFactory_instanceSet = false
var MediaDataFactory_instanceFailed = false
proc instance*(t: typedesc[MediaDataFactory]): MediaDataFactory =
    if not MediaDataFactory_instanceSet:
        MediaDataFactory_instanceSet = true
        try:
            MediaDataFactory_instanceValue = newMediaDataFactory()
        except JException:
            MediaDataFactory_instanceFailed = true
            raise
    elif MediaDataFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MediaDataFactory")
    MediaDataFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsMediaDataFactory(this: MediaDataFactory) =
    this.AVI = newMediaData("avi")
    this.BMP = newMediaData("bmp")
    this.CEL = newMediaData("cel")
    this.FITS = newMediaData("fits")
    this.FLI = newMediaData("fli")
    this.GBR = newMediaData("gbr")
    this.GIF = newMediaData("gif")
    this.GIH = newMediaData("gih")
    this.JPG = newMediaData("jpg")
    this.PIX = newMediaData("pix")
    this.PNG = newMediaData("png")
    this.PNM = newMediaData("pnm")
    this.PSD = newMediaData("psd")
    this.PSP = newMediaData("psp")
    this.PS = newMediaData("ps")
    this.SGI = newMediaData("SGI")
    this.SWF = newMediaData("swf")
    this.TGA = newMediaData("tga")
    this.TIFF = newMediaData("tiff")
    this.WMF = newMediaData("wmf")
    discard

proc initMediaDataFactory*(this: MediaDataFactory) =
    this.initFieldsMediaDataFactory()

proc newMediaDataFactory*(): MediaDataFactory =
    result = jnewNamed(MediaDataFactory(), "org.allbinary.logic.visual.media.MediaDataFactory")
    initMediaDataFactory(result)

proc getInstance*(t: typedesc[MediaDataFactory]): MediaDataFactory {.discardable.} =
        return MediaDataFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckMediaDataFactory() {.used.} =
        discard MediaDataFactory.getInstance()
        discard MediaDataFactory.instance


when defined(jClinits):
    proc jclinitMediaDataFactory*() =
        discard MediaDataFactory.instance


