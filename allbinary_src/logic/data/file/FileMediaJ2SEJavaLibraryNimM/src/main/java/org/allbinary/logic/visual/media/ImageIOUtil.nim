# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/RenderedImage as RenderedImageModule
export RenderedImageModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

type
    ImageIOUtil* = ref object of JObject

proc newImageIOUtil*(): ImageIOUtil
proc read*(t: typedesc[ImageIOUtil], file: AbFile): BufferedImage {.discardable.}
proc write*(t: typedesc[ImageIOUtil], renderedImage: RenderedImage, name: string, file: AbFile): bool {.discardable.}

import org/allbinary/logic/io/file/AbFileNativeUtil as AbFileNativeUtilModule
export AbFileNativeUtilModule


proc initImageIOUtil*(this: ImageIOUtil) =
    discard

proc newImageIOUtil*(): ImageIOUtil =
    result = jnewNamed(ImageIOUtil(), "org.allbinary.logic.visual.media.ImageIOUtil")
    initImageIOUtil(result)

proc read*(t: typedesc[ImageIOUtil], file: AbFile): BufferedImage {.discardable.} =
        return ImageIO.read(AbFileNativeUtil.get(file))

proc write*(t: typedesc[ImageIOUtil], renderedImage: RenderedImage, name: string, file: AbFile): bool {.discardable.} =
        return ImageIO.write(renderedImage, name, AbFileNativeUtil.get(file))

when defined(jStaticCheck):
    proc jStaticCheckImageIOUtil() {.used.} =
        discard ImageIOUtil.read(default(AbFile))
        discard ImageIOUtil.write(default(RenderedImage), default(string), default(AbFile))


