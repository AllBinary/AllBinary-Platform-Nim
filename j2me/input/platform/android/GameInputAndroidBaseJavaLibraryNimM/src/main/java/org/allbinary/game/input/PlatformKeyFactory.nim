# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/AndroidKeyFactory as AndroidKeyFactoryModule
export AndroidKeyFactoryModule
import org/allbinary/game/input/Input as InputModule
export InputModule

type
    PlatformKeyFactory* = ref object of JObject
        androidKeyFactory*: AndroidKeyFactory

proc newPlatformKeyFactory*(): PlatformKeyFactory
proc getInstance*(t: typedesc[PlatformKeyFactory]): PlatformKeyFactory {.discardable.}
method getString*(this: PlatformKeyFactory, keyCode: int32): string {.base, discardable.}
method isSubmission*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}
method isDelete*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}
method isBackSpace*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}
method isLeft*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}
method isRight*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}
method isUp*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}
method isDown*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}
method isEnter*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/game/input/ActivityFractureControllerUtilFactory as ActivityFractureControllerUtilFactoryModule
export ActivityFractureControllerUtilFactoryModule
import org/allbinary/game/input/AndroidGameKey as AndroidGameKeyModule
export AndroidGameKeyModule

var PlatformKeyFactory_instanceValue: JObject
var PlatformKeyFactory_instanceSet = false
var PlatformKeyFactory_instanceFailed = false
proc instance*(t: typedesc[PlatformKeyFactory]): JObject =
    if not PlatformKeyFactory_instanceSet:
        PlatformKeyFactory_instanceSet = true
        try:
            PlatformKeyFactory_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            PlatformKeyFactory_instanceFailed = true
            raise
    elif PlatformKeyFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PlatformKeyFactory")
    PlatformKeyFactory_instanceValue
proc `instance=`*(t: typedesc[PlatformKeyFactory], value: JObject) =
    PlatformKeyFactory_instanceSet = true
    PlatformKeyFactory_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsPlatformKeyFactory(this: PlatformKeyFactory) =
    this.androidKeyFactory = ActivityFractureControllerUtilFactory.getInstance()
    discard

proc initPlatformKeyFactory*(this: PlatformKeyFactory) =
    this.initFieldsPlatformKeyFactory()

proc newPlatformKeyFactory*(): PlatformKeyFactory =
    result = jnewNamed(PlatformKeyFactory(), "org.allbinary.game.input.PlatformKeyFactory")
    initPlatformKeyFactory(result)

proc getInstance*(t: typedesc[PlatformKeyFactory]): PlatformKeyFactory {.discardable.} =
        if PlatformKeyFactory.instance == NullUtil.getInstance().NULL_OBJECT:
            PlatformKeyFactory.instance = newPlatformKeyFactory()
        return PlatformKeyFactory(JObject(PlatformKeyFactory.instance))

method getString*(this: PlatformKeyFactory, keyCode: int32): string {.base, discardable.} =
        return AndroidGameKey.getString(keyCode)

method isSubmission*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isSubmission(input)

method isDelete*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isDelete(input)

method isBackSpace*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isBackSpace(input)

method isLeft*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isLeft(input)

method isRight*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isRight(input)

method isUp*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isUp(input)

method isDown*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isDown(input)

method isEnter*(this: PlatformKeyFactory, input: Input): bool {.base, discardable.} =
        return this.androidKeyFactory.isEnter(input)

when defined(jStaticCheck):
    proc jStaticCheckPlatformKeyFactory() {.used.} =
        discard PlatformKeyFactory.getInstance()
        discard PlatformKeyFactory.instance


when defined(jClinits):
    proc jclinitPlatformKeyFactory*() =
        discard PlatformKeyFactory.instance


