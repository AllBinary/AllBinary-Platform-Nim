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
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/media/Player as PlayerModule
export PlayerModule
import org/allbinary/media/audio/SoundsFactoryInterface as SoundsFactoryInterfaceModule
export SoundsFactoryInterfaceModule

#AndroidMediaMIDPLibrary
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
            AllBinaryMediaManager_THISValue = "AllBinaryMediaManagerAndroid"
        except JException:
            AllBinaryMediaManager_THISFailed = true
            raise
    elif AllBinaryMediaManager_THISFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllBinaryMediaManager")
    AllBinaryMediaManager_THISValue

var AllBinaryMediaManager_mostUsedTotalValue: int32
var AllBinaryMediaManager_mostUsedTotalSet = false
var AllBinaryMediaManager_mostUsedTotalFailed = false
proc mostUsedTotal*(t: typedesc[AllBinaryMediaManager]): int32 =
    if not AllBinaryMediaManager_mostUsedTotalSet:
        AllBinaryMediaManager_mostUsedTotalSet = true
        try:
            AllBinaryMediaManager_mostUsedTotalValue = 0
        except JException:
            AllBinaryMediaManager_mostUsedTotalFailed = true
            raise
    elif AllBinaryMediaManager_mostUsedTotalFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllBinaryMediaManager")
    AllBinaryMediaManager_mostUsedTotalValue
proc `mostUsedTotal=`*(t: typedesc[AllBinaryMediaManager], value: int32) =
    AllBinaryMediaManager_mostUsedTotalSet = true
    AllBinaryMediaManager_mostUsedTotalValue = value

import javax/microedition/media/MediaException as MediaExceptionModule
export MediaExceptionModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/GameFeatureFactory as GameFeatureFactoryModule
export GameFeatureFactoryModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory as ProgressCanvasFactoryModule
export ProgressCanvasFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/audio/Sounds as SoundsModule
export SoundsModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/media/audio/AndroidMediaPlayerWrapper as AndroidMediaPlayerWrapperModule
export AndroidMediaPlayerWrapperModule
import org/allbinary/media/audio/PlayerComposite as PlayerCompositeModule
export PlayerCompositeModule
import org/allbinary/media/audio/MediaPlayerUtil as MediaPlayerUtilModule
export MediaPlayerUtilModule
import org/allbinary/media/audio/NoPlayer as NoPlayerModule
export NoPlayerModule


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
        AllBinaryMediaManager.shutdown(soundsFactoryInterface)
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Media Manager")
        TsUtil.getInstance().gc()
        newSounds(soundsFactoryInterface).init()
        logUtil.putF(commonString.END, AllBinaryMediaManager.THIS, commonString.INIT)

proc shutdown*(t: typedesc[AllBinaryMediaManager], soundsFactoryInterface: SoundsFactoryInterface) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonString: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, "shutdown")
        if soundsFactoryInterface.isInitialized():
            newSounds(soundsFactoryInterface).stopAll()
            var soundInterfaceArray: JArray[Sound] = soundsFactoryInterface.getSoundInterfaceArray()
            var player: Player = nil
            var player2: Player = nil
            var androidMediaPlayerWrapper: AndroidMediaPlayerWrapper = nil
            block:
                var i: int32 = 0
                while i < soundInterfaceArray.length:
                    defer: i = i +% 1
                    if (not jIsNil(soundInterfaceArray[i])):
                        player = soundInterfaceArray[i].getPlayerP()
                        if (not jIsNil(player)):
                            player2 = (PlayerComposite(JObject(player))).getPlayerP()
                            if (player2 of AndroidMediaPlayerWrapper):
                                androidMediaPlayerWrapper = AndroidMediaPlayerWrapper(JObject(player2))
                                MediaPlayerUtil.getInstance().waitForMediaPlayer(androidMediaPlayerWrapper.getMediaPlayer())
                                discard
                            else:
                                raise newJException("Exception", jstr("Unknown Property Player: ") & jstr(jClassName(player)))
            newSounds(soundsFactoryInterface).closeAll()
            TsUtil.getInstance().gc()
            soundsFactoryInterface.setInitialized(false)
            AllBinaryMediaManager.mostUsedTotal = 0
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, "shutdown")

proc createPlayer*(t: typedesc[AllBinaryMediaManager], resource: string): Player {.discardable.} =
        AllBinaryMediaManager.mostUsedTotal = AllBinaryMediaManager.mostUsedTotal +% 1
        let logUtil: LogUtil = LogUtil.getInstance()
        if Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND):
            try:
                return newAndroidMediaPlayerWrapper(resource)
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                logUtil.put(jstr(jstr("Could not create AndroidMediaPlayerWrapper using NoPlayer at ") & jstr(CommonLabels.getInstance().TOTAL_LABEL)) & jstr(AllBinaryMediaManager.mostUsedTotal), AllBinaryMediaManager.THIS, "createPlayer", e)
                return NoPlayer.NO_PLAYERStatic
        else:
            return NoPlayer.NO_PLAYERStatic

proc createPlayerFromInputStream*(t: typedesc[AllBinaryMediaManager], stream: InputStream, `type`: string): Player {.discardable.} =
        raise newMediaException("No Input Stream Player")

proc playTone*(t: typedesc[AllBinaryMediaManager], frequency: int32, time: int32, volume: int32) =
        raise newMediaException("No Tone Player")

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


