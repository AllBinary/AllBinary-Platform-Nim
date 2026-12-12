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
# package org.allbinary.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/ClassLoader as ClassLoaderModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/animation/image/LazyImageRotationAnimation as LazyImageRotationAnimationModule
export LazyImageRotationAnimationModule
import org/allbinary/canvas/GameGlobalsFactory as GameGlobalsFactoryModule
export GameGlobalsFactoryModule
import org/allbinary/canvas/Processor as ProcessorModule
export ProcessorModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/game/gd/resource/GDResources as GDResourcesModule
export GDResourcesModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/thread/BaseImageLoadingProcessor as BaseImageLoadingProcessorModule
export BaseImageLoadingProcessorModule
import org/allbinary/thread/SynchObject as SynchObjectModule
export SynchObjectModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/image/NotHTMLProcessor as NotHTMLProcessorModule
export NotHTMLProcessorModule
import org/allbinary/image/NotHTMLEndProcessor as NotHTMLEndProcessorModule
export NotHTMLEndProcessorModule
import org/allbinary/image/HTMLEndProcessor as HTMLEndProcessorModule
export HTMLEndProcessorModule
import org/allbinary/image/FirstProcessor as FirstProcessorModule
export FirstProcessorModule
import org/allbinary/image/ImageCacheBase as ImageCacheBaseModule
export ImageCacheBaseModule

type
    ImageCache* = ref object of ImageCacheBase
        tsUtil*: TsUtil
        concurrentImageLoadingProcessor*: BaseImageLoadingProcessor
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        resourceUtil*: ResourceUtil
        gameGlobalsFactory*: GameGlobalsFactory
        gdResources*: GDResources
        loadNowList*: BasicArrayList
        loadSoonList*: BasicArrayList
        loadList*: BasicArrayList
        loadAfterList*: BasicArrayList
        lock*: SynchObject
        firstTime*: bool
        totalLoaded*: int32
        progressEnded*: bool
        hasAnyLazyAnimationFactories*: bool
        processor*: Processor
        endProcessor*: Processor
        LOAD_IMAGE_FOR_ANIMATION*: string

proc newImageCache*(): ImageCache
proc initImageCache*(this: ImageCache)
method firstProcess*(this: ImageCache) {.base.}
method addListener*(this: ImageCache, renderer: JObject) {.base.}
method waitForLoadNow*(this: ImageCache) {.base.}
method loadImageForAnimation*(this: ImageCache) {.base.}
method loadImages*(this: ImageCache) {.base.}
method loadImageForAnimations*(this: ImageCache) {.base.}
method loadRemainingAnimations*(this: ImageCache) {.base.}
method loadImageForLazyAnimation*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation): bool {.base, discardable.}
method loadNextImage*(this: ImageCache) {.base.}
method loadImage*(this: ImageCache, image: JQ_javax_microedition_lcdui_ImageModule.Image): bool {.base, discardable.}
method init*(this: ImageCache, image: JQ_javax_microedition_lcdui_ImageModule.Image, image2: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method creatImage*(this: ImageCache, key: string): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method get*(this: ImageCache, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
method getWithKey*(this: ImageCache, key: JObject): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
method getIndex*(this: ImageCache, key: JObject): int32 {.base, discardable.}
method createImageFromInputStream*(this: ImageCache, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
method createImageLater*(this: ImageCache, key: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method getAssociated*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation): BasicArrayList {.base, discardable.}
method add*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation) {.base.}
method insertFirst*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation) {.base.}
method progressEnded*(this: ImageCache) {.base.}
method runTask*(this: ImageCache) {.base.}
method initProgress*(this: ImageCache)
method isLazy*(this: ImageCache): bool {.base, discardable.}

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/J2MEUtil as J2MEUtilModule
export J2MEUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/game/canvas/ABToGBUtil as ABToGBUtilModule
export ABToGBUtilModule
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule
import org/allbinary/game/gd/resource/GDLazyResources as GDLazyResourcesModule
export GDLazyResourcesModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/system/Memory as MemoryModule
export MemoryModule
import org/allbinary/thread/ConcurrentImageLoadingProcessor as ConcurrentImageLoadingProcessorModule
export ConcurrentImageLoadingProcessorModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/image/ImageFactory as ImageFactoryModule
export ImageFactoryModule

var ImageCache_NULL_IMAGE_CACHEValue: ImageCache
var ImageCache_NULL_IMAGE_CACHESet = false
var ImageCache_NULL_IMAGE_CACHEFailed = false
proc NULL_IMAGE_CACHE*(t: typedesc[ImageCache]): ImageCache =
    if not ImageCache_NULL_IMAGE_CACHESet:
        ImageCache_NULL_IMAGE_CACHESet = true
        try:
            ImageCache_NULL_IMAGE_CACHEValue = newImageCache()
        except JException:
            ImageCache_NULL_IMAGE_CACHEFailed = true
            raise
    elif ImageCache_NULL_IMAGE_CACHEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageCache")
    ImageCache_NULL_IMAGE_CACHEValue


# Java field initializers run after the base initializer
proc initFieldsImageCache(this: ImageCache) =
    this.tsUtil = TsUtil.getInstance()
    this.concurrentImageLoadingProcessor = newConcurrentImageLoadingProcessor(this)
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.resourceUtil = ResourceUtil.getInstance()
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance()
    this.gdResources = GDResources.getInstance()
    this.loadNowList = newBasicArrayListD()
    this.loadSoonList = newBasicArrayListD()
    this.loadList = newBasicArrayListD()
    this.loadAfterList = newBasicArrayListD()
    this.lock = newSynchObject()
    this.firstTime = true
    this.totalLoaded = 0
    this.progressEnded = false
    this.hasAnyLazyAnimationFactories = false
    this.processor = newFirstProcessor(this)
    this.endProcessor = Processor.getInstance()
    this.LOAD_IMAGE_FOR_ANIMATION = "Load Image Animation"
    discard

proc initImageCache*(this: ImageCache) =
        initImageCacheBase(this)
        this.initFieldsImageCache()
        discard

proc newImageCache*(): ImageCache =
    result = jnewNamed(ImageCache(), "org.allbinary.image.ImageCache")
    initImageCache(result)

method firstProcess*(this: ImageCache) {.base.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        let isHTML: bool = J2MEUtil.isHTML()
        if isHTML:
            this.processor = Processor.getInstance()
            this.endProcessor = newHTMLEndProcessor(this)
            discard
        else:
            this.processor = newNotHTMLProcessor(this)
            this.endProcessor = newNotHTMLEndProcessor(this)
            try:
                this.runTask()
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME)

method addListener*(this: ImageCache, renderer: JObject) {.base.} =
        discard

method waitForLoadNow*(this: ImageCache) {.base.} =
        if this.firstTime:
            let abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            let abCanvas: AllBinaryGameCanvas = AllBinaryGameCanvas(JObject(abToGBUtil.abCanvas))
            while this.loadNowList.isEmpty() and ((not abCanvas.isInitialized()) or (abCanvas.isInitialized() and this.hasAnyLazyAnimationFactories)) and (not this.progressEnded):
                JThread.sleep(120)
            this.firstTime = false

method loadImageForAnimation*(this: ImageCache) {.base.} =
        var lazyImageRotationAnimation: LazyImageRotationAnimation = nil
        block:
            if this.loadNowList.isEmpty():
                this.endProcessor.process()
                if this.loadSoonList.isEmpty():
                    if this.loadAfterList.isEmpty():
                        if this.firstTime:
                            discard
                        elif this.gameGlobalsFactory.newCanvas:
                            discard
                        else:
                            this.loadNextImage()
                        return
                    else:
                        lazyImageRotationAnimation = LazyImageRotationAnimation(JObject(this.loadAfterList.get(0)))
                        if this.loadImageForLazyAnimation(lazyImageRotationAnimation):
                            this.loadAfterList.remove(lazyImageRotationAnimation)
                else:
                    lazyImageRotationAnimation = LazyImageRotationAnimation(JObject(this.loadSoonList.get(0)))
                    if this.loadImageForLazyAnimation(lazyImageRotationAnimation):
                        this.loadSoonList.remove(lazyImageRotationAnimation)
                return
            lazyImageRotationAnimation = LazyImageRotationAnimation(JObject(this.loadNowList.get(0)))
        if this.loadImageForLazyAnimation(lazyImageRotationAnimation):
            block:
                this.loadNowList.remove(lazyImageRotationAnimation)
            if lazyImageRotationAnimation.layoutIndex != 0:
                let list: BasicArrayList = this.getAssociated(lazyImageRotationAnimation)
                block:
                    let size: int32 = list.size()
                    if size > 0:
                        this.loadSoonList.addAllList(list)
            let progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            let isHTML: bool = J2MEUtil.isHTML()
            if this.loadNowList.isEmpty() and ((not isHTML) or this.firstTime):
                progressCanvas.endFromInitialLazyLoadingComplete()
                discard
            else:
                if this.totalLoaded mod 10 == 0:
                    progressCanvas.addNormalPortion(1, this.LOAD_IMAGE_FOR_ANIMATION)

method loadImages*(this: ImageCache) {.base.} =
        while (not this.loadList.isEmpty()) or (not this.loadNowList.isEmpty()):
            this.loadImageForAnimations()
            this.loadNextImage()

method loadImageForAnimations*(this: ImageCache) {.base.} =
        while (not this.loadNowList.isEmpty()):
            this.loadImageForAnimation()

method loadRemainingAnimations*(this: ImageCache) {.base.} =
        while (not this.loadAfterList.isEmpty()) or (not this.loadNowList.isEmpty()):
            while (not this.loadNowList.isEmpty()):
                this.loadImageForAnimation()
            var lazyImageRotationAnimation: LazyImageRotationAnimation = nil
            block:
                if (not this.loadAfterList.isEmpty()):
                    lazyImageRotationAnimation = LazyImageRotationAnimation(JObject(this.loadAfterList.removeAt(0)))
            if (not jIsNil(lazyImageRotationAnimation)):
                this.loadImageForLazyAnimation(lazyImageRotationAnimation)

method loadImageForLazyAnimation*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation): bool {.base, discardable.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage()
        if this.loadImage(image):
            lazyImageRotationAnimation.setRealAnimation()
            return true
        return false

method loadNextImage*(this: ImageCache) {.base.} =
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = nil
        block:
            if this.loadList.size() == 0:
                return
            image = JQ_javax_microedition_lcdui_ImageModule.Image(JObject(this.loadList.removeAt(0)))
        this.loadImage(image)

method loadImage*(this: ImageCache, image: JQ_javax_microedition_lcdui_ImageModule.Image): bool {.base, discardable.} =
        if image.isReady():
            return true
        else:
            if (not jIsNil(image.getImage())):
                if image.setReady():
                    if image.isReady():
                        this.totalLoaded = this.totalLoaded +% 1
                        return true
            else:
                let key: string = image.getName()
                let image2: JQ_javax_microedition_lcdui_ImageModule.Image = this.creatImage(key)
                if image2.isReady():
                    this.init(image, image2)
                    return true
                else:
                    image.setImage(image2.getImage())
        return false

method init*(this: ImageCache, image: JQ_javax_microedition_lcdui_ImageModule.Image, image2: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        image.init(image2.getImage())

method creatImage*(this: ImageCache, key: string): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let inputStream: InputStream = this.resourceUtil.getResourceAsStream(key)
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = ImageFactory.getInstance().createImageFromInputStream(inputStream)
        image.setName(key)
        return image

method get*(this: ImageCache, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        var foundIndex: int32 = this.getIndexWH(width, height)
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = this.getFromAvailable(foundIndex, width, height)
        if (jSame(image, NullImage.NULL_IMAGEStatic)):
            this.volume = this.volume + (width *% height)
            if this.volume > 32000:
                this.tsUtil.gc()
                this.volume = 0
            image = this.createImage(caller, width, height)
            if this.nextIndex > this.widths.length -% 1:
                if foundIndex == -1:
                    foundIndex = this.nextIndex
                    this.widths[this.nextIndex] = width
                    this.heights[this.nextIndex] = height
                    this.nextIndex = this.nextIndex +% 1
                this.listOfList[foundIndex].add(image)
        return image

method getWithKey*(this: ImageCache, key: JObject): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = this.getImage(key)
        if (jSame(image, NullImage.NULL_IMAGEStatic)):
            let inputStream: InputStream = nil
            try:
                image = this.createImageFromInputStream(key, inputStream)
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                this.logUtil.put("Exception: Trying Again After GC", this, this.commonStrings.GET, e)
                this.logUtil.putF(newStringMaker().append("InputStream: ").append(StringUtil.getInstance().toString(inputStream)).toString(), this, this.commonStrings.GET)
                this.tsUtil.gc()
                this.tsUtil.gc()
                this.logUtil.putF(Memory.getInfo(), this, this.commonStrings.GET)
                JThread.sleep(100)
                image = this.createImageFromInputStream(key, inputStream)
            this.hashtable.put(key, image)
        return image

method getIndex*(this: ImageCache, key: JObject): int32 {.base, discardable.} =
        let gdResources: GDResources = GDResources.getInstance()
        let resourceStringArray: JArray[string] = gdResources.resourceStringArray
        let size: int32 = resourceStringArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if resourceStringArray[index] == key:
                    return index
        this.logUtil.putF(newStringMaker().append("unable to find key: ").append(StringUtil.getInstance().toString(key)).toString(), this, this.commonStrings.RUN)
        raise newJException("RuntimeException", "")

method createImageFromInputStream*(this: ImageCache, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        let gdLazyResources: GDLazyResources = GDLazyResources.getInstance()
        var resourceStringArray: JArray[string] = gdLazyResources.requiredResourcesBeforeLoadingArray
        let size: int32 = resourceStringArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if key == resourceStringArray[index]:
                    return this.creatImage(jCastString(key))
        this.runTask()
        let index: int32 = this.getIndex(key)
        let width: int32 = gdLazyResources.imageResourceWidthArray[index]
        let height: int32 = gdLazyResources.imageResourceHeightArray[index]
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.createImageLater(jCastString(key), width, height)
        block:
            this.loadList.add(image)
        return image

method createImageLater*(this: ImageCache, key: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return JQ_javax_microedition_lcdui_ImageModule.Image.createImageLater(key, width, height)

method getAssociated*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation): BasicArrayList {.base, discardable.} =
        let list: BasicArrayList = newBasicArrayListD()
        block:
            var lazyImageRotationAnimation2: LazyImageRotationAnimation = nil
            let size: int32 = this.loadAfterList.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    lazyImageRotationAnimation2 = LazyImageRotationAnimation(JObject(this.loadAfterList.get(index)))
                    if lazyImageRotationAnimation2.instanceId == lazyImageRotationAnimation.instanceId:
                        list.add(lazyImageRotationAnimation2)
            let size2: int32 = list.size()
            block:
                var index: int32 = 0
                while index < size2:
                    defer: index = index +% 1
                    this.loadAfterList.remove(list.get(index))
        return list

method add*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation) {.base.} =
        block:
            this.loadAfterList.add(lazyImageRotationAnimation)

method insertFirst*(this: ImageCache, lazyImageRotationAnimation: LazyImageRotationAnimation) {.base.} =
        if this.loadNowList.contains(lazyImageRotationAnimation):
            discard
        else:
            block:
                this.loadNowList.add(lazyImageRotationAnimation)
                this.loadAfterList.remove(lazyImageRotationAnimation)
        this.runTask()

method progressEnded*(this: ImageCache) {.base.} =
        this.progressEnded = true

method runTask*(this: ImageCache) {.base.} =
        this.processor.process()

method initProgress*(this: ImageCache) =
        if this.firstTime:
            this.firstTime = false

method isLazy*(this: ImageCache): bool {.base, discardable.} =
        return true

when defined(jStaticCheck):
    proc jStaticCheckImageCache() {.used.} =
        discard ImageCache.NULL_IMAGE_CACHE


when defined(jClinits):
    proc jclinitImageCache*() =
        discard ImageCache.NULL_IMAGE_CACHE


when declared(newImageCacheHook0):
    newImageCacheHook0 = proc (): ImageCacheBase = newImageCache()

