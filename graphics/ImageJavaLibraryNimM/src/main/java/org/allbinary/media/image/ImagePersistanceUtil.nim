#[
  
  To change this license header, choose License Headers in Project Properties. 
  To change this template file, choose Tools | Templates 
  and open the template in the editor.  
]#
# Generated Code Do Not Modify
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/File as FileModule
export FileModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/util/Iterator as IteratorModule
export IteratorModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    ImagePersistanceUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newImagePersistanceUtil*(): ImagePersistanceUtil
proc getInstance*(t: typedesc[ImagePersistanceUtil]): ImagePersistanceUtil {.discardable.}
method saveWithBatik*(this: ImagePersistanceUtil, file: AbFile, bufferedImage: BufferedImage) {.base.}
method saveWithImageIO*(this: ImagePersistanceUtil, filePath: string, bufferedImage: BufferedImage) {.base.}
method saveWithImageIO*(this: ImagePersistanceUtil, file: JFile, bufferedImage: BufferedImage) {.base.}

import org/allbinary/logic/io/AbFileOutputStream as AbFileOutputStreamModule
export AbFileOutputStreamModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/apache/batik/ext/awt/image/codec/png/PNGImageWriter as PNGImageWriterModule
export PNGImageWriterModule

var ImagePersistanceUtil_instanceValue: ImagePersistanceUtil
var ImagePersistanceUtil_instanceSet = false
var ImagePersistanceUtil_instanceFailed = false
proc instance*(t: typedesc[ImagePersistanceUtil]): ImagePersistanceUtil =
    if not ImagePersistanceUtil_instanceSet:
        ImagePersistanceUtil_instanceSet = true
        try:
            ImagePersistanceUtil_instanceValue = newImagePersistanceUtil()
        except JException:
            ImagePersistanceUtil_instanceFailed = true
            raise
    elif ImagePersistanceUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImagePersistanceUtil")
    ImagePersistanceUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImagePersistanceUtil(this: ImagePersistanceUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initImagePersistanceUtil*(this: ImagePersistanceUtil) =
    this.initFieldsImagePersistanceUtil()

proc newImagePersistanceUtil*(): ImagePersistanceUtil =
    result = jnewNamed(ImagePersistanceUtil(), "org.allbinary.media.image.ImagePersistanceUtil")
    initImagePersistanceUtil(result)

proc getInstance*(t: typedesc[ImagePersistanceUtil]): ImagePersistanceUtil {.discardable.} =
        return ImagePersistanceUtil.instance

method saveWithBatik*(this: ImagePersistanceUtil, file: AbFile, bufferedImage: BufferedImage) {.base.} =
        let batikPNGImageWriter: PNGImageWriter = newPNGImageWriter()
        let fileOutputStream: AbFileOutputStream = AbFileOutputStream.createFromAbFile(file)
        try:
            batikPNGImageWriter.writeImage(bufferedImage, fileOutputStream)
        finally:
            fileOutputStream.flush()
            StreamUtil.getInstance().close(fileOutputStream)
        this.logUtil.putF(jstr("Wrote Image: ") & jstr(file.getAbsolutePath()), this, this.commonStrings.SAVE)

method saveWithImageIO*(this: ImagePersistanceUtil, filePath: string, bufferedImage: BufferedImage) {.base.} =
        this.saveWithImageIO(newJFile(filePath), bufferedImage)

method saveWithImageIO*(this: ImagePersistanceUtil, file: JFile, bufferedImage: BufferedImage) {.base.} =
        var writer: ImageWriter = nil
        var ios: ImageOutputStream = nil
        try:
            let iter: Iterator = ImageIO.getImageWritersByFormatName("jpeg")
            if (not iter.hasNext()):
                this.logUtil.putF("Unable to save image to jpeg file type.", this, this.commonStrings.SAVE)
                return
            writer = ImageWriter(JObject(iter.next()))
            ios = ImageIO.createImageOutputStream(file)
            writer.setOutput(ios)
            let iwp: ImageWriteParam = writer.getDefaultWriteParam()
            iwp.setCompressionMode(ImageWriteParam.MODE_EXPLICIT)
            iwp.setCompressionQuality(0.95'f32)
            writer.write(nil, newIIOImage(bufferedImage, nil, nil), iwp)
            this.logUtil.putF(jstr("Wrote Image: ") & jstr(file.getAbsolutePath()), this, this.commonStrings.SAVE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e)
        finally:
            try:
                if (not jIsNil(ios)):
                    ios.flush()
                    try:
                        if (not jIsNil(ios)):
                            this.logUtil.putF(ios.toString(), ios, this.commonStrings.CLOSE)
                            ios.close()
                    except CatchableError as jcaught:
                        let e = jToException(jcaught)
                        this.logUtil.put(this.commonStrings.EXCEPTION, ios, this.commonStrings.CLOSE, e)
                if (not jIsNil(writer)):
                    writer.dispose()
            except CatchableError as jcaught:
                let jexception = jToException(jcaught)
                if jCatches(jexception, "IOException"):
                    let e2 = jexception
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e2)
                else:
                    raise jcaught

when defined(jStaticCheck):
    proc jStaticCheckImagePersistanceUtil() {.used.} =
        discard ImagePersistanceUtil.getInstance()
        discard ImagePersistanceUtil.instance


when defined(jClinits):
    proc jclinitImagePersistanceUtil*() =
        discard ImagePersistanceUtil.instance


