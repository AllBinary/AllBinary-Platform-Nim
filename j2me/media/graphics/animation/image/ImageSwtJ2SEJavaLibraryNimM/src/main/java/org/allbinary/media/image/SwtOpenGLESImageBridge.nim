# Generated Code Do Not Modify
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as ImageModule
export ImageModule
import org/allbinary/graphics/opengles/OpenGLUtil as OpenGLUtilModule
export OpenGLUtilModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/image/opengles/OpenGLESImageExclusionUtil as OpenGLESImageExclusionUtilModule
export OpenGLESImageExclusionUtilModule

# Shares image operations between the SWT and OpenGL implementations. 
type
    SwtOpenGLESImageBridge* = ref object of JObject

proc newSwtOpenGLESImageBridge*(): SwtOpenGLESImageBridge
proc initSwtOpenGLESImageBridge*(this: SwtOpenGLESImageBridge)
proc addImage*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLUtil, image: Image): Image {.discardable.}
proc isCustomScaling*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLESImageExclusionUtil, image: Image): bool {.discardable.}
proc getOpenGLESImage*(t: typedesc[SwtOpenGLESImageBridge], image: Image): OpenGLESImage {.discardable.}
proc getBitmapImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): Image {.discardable.}
proc asImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): Image {.discardable.}



proc initSwtOpenGLESImageBridge*(this: SwtOpenGLESImageBridge) =
        discard
        discard

proc newSwtOpenGLESImageBridge*(): SwtOpenGLESImageBridge =
    result = SwtOpenGLESImageBridge()
    initSwtOpenGLESImageBridge(result)

proc addImage*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLUtil, image: Image): Image {.discardable.} =
        return util.addImage(image)

proc isCustomScaling*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLESImageExclusionUtil, image: Image): bool {.discardable.} =
        return util.isCustomScaling(image)

proc getOpenGLESImage*(t: typedesc[SwtOpenGLESImageBridge], image: Image): OpenGLESImage {.discardable.} =
        return OpenGLESImage(JObject(image))

proc getBitmapImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): Image {.discardable.} =
        return image.openGLBitmap.getImage()

proc asImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): Image {.discardable.} =
        return image

