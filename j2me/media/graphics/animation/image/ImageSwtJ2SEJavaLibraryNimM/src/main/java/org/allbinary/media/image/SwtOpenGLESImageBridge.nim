# Generated Code Do Not Modify
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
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
proc addImage*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
proc isCustomScaling*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLESImageExclusionUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): bool {.discardable.}
proc getOpenGLESImage*(t: typedesc[SwtOpenGLESImageBridge], image: JQ_javax_microedition_lcdui_ImageModule.Image): OpenGLESImage {.discardable.}
proc getBitmapImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
proc asImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}



proc initSwtOpenGLESImageBridge*(this: SwtOpenGLESImageBridge) =
        discard
        discard

proc newSwtOpenGLESImageBridge*(): SwtOpenGLESImageBridge =
    result = jnewNamed(SwtOpenGLESImageBridge(), "org.allbinary.media.image.SwtOpenGLESImageBridge")
    initSwtOpenGLESImageBridge(result)

proc addImage*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        return util.addImage(image)

proc isCustomScaling*(t: typedesc[SwtOpenGLESImageBridge], util: OpenGLESImageExclusionUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): bool {.discardable.} =
        return util.isCustomScaling(image)

proc getOpenGLESImage*(t: typedesc[SwtOpenGLESImageBridge], image: JQ_javax_microedition_lcdui_ImageModule.Image): OpenGLESImage {.discardable.} =
        return OpenGLESImage(JObject(image))

proc getBitmapImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        return image.openGLBitmap.getImage()

proc asImage*(t: typedesc[SwtOpenGLESImageBridge], image: OpenGLESImage): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        return image

when defined(jStaticCheck):
    proc jStaticCheckSwtOpenGLESImageBridge() {.used.} =
        discard SwtOpenGLESImageBridge.addImage(default(OpenGLUtil), default(JQ_javax_microedition_lcdui_ImageModule.Image))
        discard SwtOpenGLESImageBridge.isCustomScaling(default(OpenGLESImageExclusionUtil), default(JQ_javax_microedition_lcdui_ImageModule.Image))
        discard SwtOpenGLESImageBridge.getOpenGLESImage(default(JQ_javax_microedition_lcdui_ImageModule.Image))
        discard SwtOpenGLESImageBridge.getBitmapImage(default(OpenGLESImage))
        discard SwtOpenGLESImageBridge.asImage(default(OpenGLESImage))


