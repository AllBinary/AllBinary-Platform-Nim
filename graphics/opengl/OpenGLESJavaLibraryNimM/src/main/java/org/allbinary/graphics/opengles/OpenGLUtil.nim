# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/device/LoadTextures as LoadTexturesModule
export LoadTexturesModule
import org/allbinary/device/OpenGLESGraphics as OpenGLESGraphicsModule
export OpenGLESGraphicsModule
import org/allbinary/graphics/displayable/CanvasStrings as CanvasStringsModule
export CanvasStringsModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/opengles/renderer/RendererStrings as RendererStringsModule
export RendererStringsModule
import org/allbinary/image/PreResourceImageUtil as PreResourceImageUtilModule
export PreResourceImageUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/thread/SynchObject as SynchObjectModule
export SynchObjectModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    OpenGLUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        renderStrings*: RendererStrings
        canvasStrings*: CanvasStrings
        displayInfoSingleton*: DisplayInfoSingleton
        preResourceImageUtil*: PreResourceImageUtil
        lockObject*: SynchObject
        anyType*: SynchObject
        list*: BasicArrayList
        runnableList*: BasicArrayList
        created*: bool
        surfaceCreatedAndInitialized*: bool

proc newOpenGLUtil*(): OpenGLUtil
proc getInstance*(t: typedesc[OpenGLUtil]): OpenGLUtil {.discardable.}
method onSurfaceCreated*(this: OpenGLUtil, gl: GL10) {.base.}
method onSurfaceCreated*(this: OpenGLUtil, gl: GL10, loadTextures: LoadTextures) {.base.}
method onSurfaceChanged*(this: OpenGLUtil, gl: GL10, graphics: OpenGLESGraphics) {.base.}
method addImage*(this: OpenGLUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method clear*(this: OpenGLUtil) {.base.}
method addRunnable*(this: OpenGLUtil, runnable: Runnable) {.base.}
method processRunnables*(this: OpenGLUtil) {.base.}
method set*(this: OpenGLUtil, gl: GL10) {.base.}

import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/image/opengles/OpenGLImageCache as OpenGLImageCacheModule
export OpenGLImageCacheModule
import org/allbinary/image/opengles/OpenGLImageCacheFactory as OpenGLImageCacheFactoryModule
export OpenGLImageCacheFactoryModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/graphics/opengles/OpenGLCapabilities as OpenGLCapabilitiesModule
export OpenGLCapabilitiesModule
import org/allbinary/graphics/opengles/OpenGLLogUtil as OpenGLLogUtilModule
export OpenGLLogUtilModule

var OpenGLUtil_instanceValue: OpenGLUtil
var OpenGLUtil_instanceSet = false
var OpenGLUtil_instanceFailed = false
proc instance*(t: typedesc[OpenGLUtil]): OpenGLUtil =
    if not OpenGLUtil_instanceSet:
        OpenGLUtil_instanceSet = true
        try:
            OpenGLUtil_instanceValue = newOpenGLUtil()
        except JException:
            OpenGLUtil_instanceFailed = true
            raise
    elif OpenGLUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLUtil")
    OpenGLUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLUtil(this: OpenGLUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.renderStrings = RendererStrings.getInstance()
    this.canvasStrings = CanvasStrings.getInstance()
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance()
    this.preResourceImageUtil = PreResourceImageUtil.getInstance()
    this.lockObject = newSynchObject()
    this.anyType = newSynchObject()
    this.list = newBasicArrayListD()
    this.runnableList = newBasicArrayListD()
    this.created = false
    this.surfaceCreatedAndInitialized = false
    discard

proc initOpenGLUtil*(this: OpenGLUtil) =
    this.initFieldsOpenGLUtil()

proc newOpenGLUtil*(): OpenGLUtil =
    result = jnewNamed(OpenGLUtil(), "org.allbinary.graphics.opengles.OpenGLUtil")
    initOpenGLUtil(result)

proc getInstance*(t: typedesc[OpenGLUtil]): OpenGLUtil {.discardable.} =
        return OpenGLUtil.instance

method onSurfaceCreated*(this: OpenGLUtil, gl: GL10) {.base.} =
        try:
            if (not this.created):
                this.created = true
                PreLogUtil.put(jstr(CommonLabels.getInstance().START_LABEL) & jstr(OpenGLCapabilities.getInstance().toString()), this, this.renderStrings.ON_SURFACE_CREATED)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e)

method onSurfaceCreated*(this: OpenGLUtil, gl: GL10, loadTextures: LoadTextures) {.base.} =
        try:
            loadTextures.load(gl)
            OpenGLLogUtil.getInstance().logError(gl)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e)

method onSurfaceChanged*(this: OpenGLUtil, gl: GL10, graphics: OpenGLESGraphics) {.base.} =
        if (not this.surfaceCreatedAndInitialized):
            graphics.init()
            this.surfaceCreatedAndInitialized = true
        graphics.update()
        let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.update(graphics)
        (OpenGLImageCache(JObject(OpenGLImageCacheFactory.getInstance()))).update(gl)
        this.processRunnables()
        this.set(gl)

method addImage*(this: OpenGLUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let encapsulateImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.preResourceImageUtil.encapsulate(image)
        if encapsulateImage != image:
            block:
                this.list.add(encapsulateImage)
            return encapsulateImage
        return image

method clear*(this: OpenGLUtil) {.base.} =
        block:
            this.list.clear()

method addRunnable*(this: OpenGLUtil, runnable: Runnable) {.base.} =
        block:
            if (not this.runnableList.contains(runnable)):
                this.runnableList.add(runnable)
                this.displayInfoSingleton.add(this.canvasStrings.SCALED_IMAGES)

method processRunnables*(this: OpenGLUtil) {.base.} =
        block:
            var runnable: Runnable = nil
            let size: int32 = this.runnableList.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    runnable = Runnable(JObject(this.runnableList.get(index)))
                    runnable.run()
            this.runnableList.clear()

method set*(this: OpenGLUtil, gl: GL10) {.base.} =
        let size: int32 = this.list.size()
        var image: OpenGLESImage = nil
        block:
            var index2: int32 = 0
            while index2 < size:
                defer: index2 = index2 +% 1
                image = OpenGLESImage(JObject(this.list.get(index2)))
                image.set(gl)

when defined(jStaticCheck):
    proc jStaticCheckOpenGLUtil() {.used.} =
        discard OpenGLUtil.getInstance()
        discard OpenGLUtil.instance


when defined(jClinits):
    proc jclinitOpenGLUtil*() =
        discard OpenGLUtil.instance


