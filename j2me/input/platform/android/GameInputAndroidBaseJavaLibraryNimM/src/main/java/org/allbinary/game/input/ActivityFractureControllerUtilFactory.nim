# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/AndroidKeyFactory as AndroidKeyFactoryModule
export AndroidKeyFactoryModule

type
    ActivityFractureControllerUtilFactory* = ref object of JObject

proc newActivityFractureControllerUtilFactory*(): ActivityFractureControllerUtilFactory
proc getInstance*(t: typedesc[ActivityFractureControllerUtilFactory]): AndroidKeyFactory {.discardable.}

import org/allbinary/android/AndroidInfoFactory as AndroidInfoFactoryModule
export AndroidInfoFactoryModule
import org/allbinary/game/input/AndroidAPI12KeyFactory as AndroidAPI12KeyFactoryModule
export AndroidAPI12KeyFactoryModule
import org/allbinary/game/input/AndroidAPI9KeyFactory as AndroidAPI9KeyFactoryModule
export AndroidAPI9KeyFactoryModule
import org/allbinary/game/input/AndroidAPI1KeyFactory as AndroidAPI1KeyFactoryModule
export AndroidAPI1KeyFactoryModule


proc initActivityFractureControllerUtilFactory*(this: ActivityFractureControllerUtilFactory) =
    discard

proc newActivityFractureControllerUtilFactory*(): ActivityFractureControllerUtilFactory =
    result = jnewNamed(ActivityFractureControllerUtilFactory(), "org.allbinary.game.input.ActivityFractureControllerUtilFactory")
    initActivityFractureControllerUtilFactory(result)

proc getInstance*(t: typedesc[ActivityFractureControllerUtilFactory]): AndroidKeyFactory {.discardable.} =
        let SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        if SDK_VERSION <= 8:
            return AndroidAPI1KeyFactory.getInstance()
        elif SDK_VERSION <= 11:
            return AndroidAPI9KeyFactory.getInstance()
        else:
            return AndroidAPI12KeyFactory.getAPI12Instance()

when defined(jStaticCheck):
    proc jStaticCheckActivityFractureControllerUtilFactory() {.used.} =
        discard ActivityFractureControllerUtilFactory.getInstance()


