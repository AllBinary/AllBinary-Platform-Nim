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
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
import java/io/BufferedInputStream as BufferedInputStreamModule
export BufferedInputStreamModule
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/media/Player as PlayerModule
export PlayerModule
import org/allbinary/media/audio/SoundsFactoryInterface as SoundsFactoryInterfaceModule
export SoundsFactoryInterfaceModule

#J2SEMediaMIDPMinimalJavaLibrary
type
    AllBinaryMediaManager* = ref object of JObject

proc newAllBinaryMediaManager*(): AllBinaryMediaManager
proc initAllBinaryMediaManager*(this: AllBinaryMediaManager)
proc isMuted*(t: typedesc[AllBinaryMediaManager]): bool {.discardable.}
proc setMuted*(t: typedesc[AllBinaryMediaManager], aMuted: bool)
proc update*(t: typedesc[AllBinaryMediaManager]): bool {.discardable.}
proc init*(t: typedesc[AllBinaryMediaManager], soundsFactoryInterface: SoundsFactoryInterface)
proc shutdown*(t: typedesc[AllBinaryMediaManager], soundsFactoryInterface: SoundsFactoryInterface)
proc createPlayer*(t: typedesc[AllBinaryMediaManager], resource: string): Player {.discardable.}
proc createPlayerFromInputStream*(t: typedesc[AllBinaryMediaManager], stream: InputStream, `type`: string): Player {.discardable.}
proc playTone*(t: typedesc[AllBinaryMediaManager], frequency: int32, time: int32, volume: int32)
proc isInitialized*(t: typedesc[AllBinaryMediaManager]): bool {.discardable.}

var AllBinaryMediaManager_THISValue: string
var AllBinaryMediaManager_THISSet = false
var AllBinaryMediaManager_THISFailed = false
proc THIS*(t: typedesc[AllBinaryMediaManager]): string =
    if not AllBinaryMediaManager_THISSet:
        AllBinaryMediaManager_THISSet = true
        try:
            AllBinaryMediaManager_THISValue = "AllBinaryMediaManagerPC"
        except JException:
            AllBinaryMediaManager_THISFailed = true
            raise
    elif AllBinaryMediaManager_THISFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllBinaryMediaManager")
    AllBinaryMediaManager_THISValue

var AllBinaryMediaManager_CREATE_PLAYERValue: string
var AllBinaryMediaManager_CREATE_PLAYERSet = false
var AllBinaryMediaManager_CREATE_PLAYERFailed = false
proc CREATE_PLAYERPrivate*(t: typedesc[AllBinaryMediaManager]): string =
    if not AllBinaryMediaManager_CREATE_PLAYERSet:
        AllBinaryMediaManager_CREATE_PLAYERSet = true
        try:
            AllBinaryMediaManager_CREATE_PLAYERValue = "createPlayer"
        except JException:
            AllBinaryMediaManager_CREATE_PLAYERFailed = true
            raise
    elif AllBinaryMediaManager_CREATE_PLAYERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllBinaryMediaManager")
    AllBinaryMediaManager_CREATE_PLAYERValue

import javax/microedition/media/Manager as ManagerModule
export ManagerModule
import javax/microedition/media/MediaException as MediaExceptionModule
export MediaExceptionModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/audio/AudioContentTypeDataFactory as AudioContentTypeDataFactoryModule
export AudioContentTypeDataFactoryModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/GameFeatureFactory as GameFeatureFactoryModule
export GameFeatureFactoryModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/Sounds as SoundsModule
export SoundsModule
import org/allbinary/media/audio/NoPlayer as NoPlayerModule
export NoPlayerModule
import org/allbinary/media/audio/PCClipWavPlayer as PCClipWavPlayerModule
export PCClipWavPlayerModule


proc initAllBinaryMediaManager*(this: AllBinaryMediaManager) =
        discard
        discard

proc newAllBinaryMediaManager*(): AllBinaryMediaManager =
    result = jnewNamed(AllBinaryMediaManager(), "org.allbinary.media.audio.AllBinaryMediaManager")
    initAllBinaryMediaManager(result)

proc isMuted*(t: typedesc[AllBinaryMediaManager]): bool {.discardable.} =
        return false

proc setMuted*(t: typedesc[AllBinaryMediaManager], aMuted: bool) =
        discard

proc update*(t: typedesc[AllBinaryMediaManager]): bool {.discardable.} =
        return true

proc init*(t: typedesc[AllBinaryMediaManager], soundsFactoryInterface: SoundsFactoryInterface) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonString: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, commonString.INIT)
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Media Manager")
        newSounds(soundsFactoryInterface).init()

proc shutdown*(t: typedesc[AllBinaryMediaManager], soundsFactoryInterface: SoundsFactoryInterface) =
        newSounds(soundsFactoryInterface).stopAll()
        newSounds(soundsFactoryInterface).closeAll()
        TsUtil.getInstance().gc()

proc createPlayer*(t: typedesc[AllBinaryMediaManager], resource: string): Player {.discardable.} =
        if (not jIsNil(resource)) and (not jIsNil(Manager.TONE_DEVICE_LOCATOR)) and jStartsWith(resource, Manager.TONE_DEVICE_LOCATOR):
            return AllBinaryMediaManager.createPlayerFromInputStream(newByteArrayInputStream(NullUtil.getInstance().NULL_BYTE_ARRAY), AudioContentTypeDataFactory.getInstance().MIME_AUDIO_TONE.getName())
        elif Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND):
            try:
                let inputStream: InputStream = ResourceUtil.getInstance().getResourceAsStream(resource)
                let bufferedInputStream: BufferedInputStream = newBufferedInputStream(inputStream)
                return newPCClipWavPlayer(bufferedInputStream)
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                let logUtil: LogUtil = LogUtil.getInstance()
                let commonString: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonString.EXCEPTION, AllBinaryMediaManager.THIS, AllBinaryMediaManager.CREATE_PLAYERPrivate, e)
                return NoPlayer.NO_PLAYERStatic
        else:
            return NoPlayer.NO_PLAYERStatic

proc createPlayerFromInputStream*(t: typedesc[AllBinaryMediaManager], stream: InputStream, `type`: string): Player {.discardable.} =
        raise newMediaException("No Impl")

proc playTone*(t: typedesc[AllBinaryMediaManager], frequency: int32, time: int32, volume: int32) =
        raise newMediaException("No Impl")

proc isInitialized*(t: typedesc[AllBinaryMediaManager]): bool {.discardable.} =
        return true

when defined(jStaticCheck):
    proc jStaticCheckAllBinaryMediaManager() {.used.} =
        discard AllBinaryMediaManager.isMuted()
        AllBinaryMediaManager.setMuted(default(bool))
        discard AllBinaryMediaManager.update()
        AllBinaryMediaManager.init(default(SoundsFactoryInterface))
        AllBinaryMediaManager.shutdown(default(SoundsFactoryInterface))
        discard AllBinaryMediaManager.createPlayer(default(string))
        discard AllBinaryMediaManager.createPlayerFromInputStream(default(InputStream), default(string))
        AllBinaryMediaManager.playTone(default(int32), default(int32), default(int32))
        discard AllBinaryMediaManager.isInitialized()


