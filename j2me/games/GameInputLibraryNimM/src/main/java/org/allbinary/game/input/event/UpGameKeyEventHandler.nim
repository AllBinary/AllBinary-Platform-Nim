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
# package org.allbinary.game.input.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/LocalPlayerInputIdFactory as LocalPlayerInputIdFactoryModule
export LocalPlayerInputIdFactoryModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/game/input/event/UpGameKeyEventHandlerBase as UpGameKeyEventHandlerBaseModule
export UpGameKeyEventHandlerBaseModule

type
    UpGameKeyEventHandler* = ref object of UpGameKeyEventHandlerBase
        playerInputIdFactory*: LocalPlayerInputIdFactory

proc newUpGameKeyEventHandler*(): UpGameKeyEventHandler
proc initUpGameKeyEventHandler*(this: UpGameKeyEventHandler)
proc getInstance*(t: typedesc[UpGameKeyEventHandler]): UpGameKeyEventHandler {.discardable.}
method getInstanceForDevice*(this: UpGameKeyEventHandler, deviceId: int32): UpGameKeyEventHandlerBase {.base, discardable.}
method getInstanceForPlayer*(this: UpGameKeyEventHandler, playerInputId: int32): UpGameKeyEventHandlerBase {.base, discardable.}
method removeAllListeners*(this: UpGameKeyEventHandler)
method removeListenerSingleThreaded*(this: UpGameKeyEventHandler, eventListenerInterface: EventListenerInterface)
method removeListener*(this: UpGameKeyEventHandler, eventListenerInterface: EventListenerInterface)


var UpGameKeyEventHandler_instanceValue: UpGameKeyEventHandler
var UpGameKeyEventHandler_instanceSet = false
var UpGameKeyEventHandler_instanceFailed = false
proc instance*(t: typedesc[UpGameKeyEventHandler]): UpGameKeyEventHandler =
    if not UpGameKeyEventHandler_instanceSet:
        UpGameKeyEventHandler_instanceSet = true
        try:
            UpGameKeyEventHandler_instanceValue = newUpGameKeyEventHandler()
        except JException:
            UpGameKeyEventHandler_instanceFailed = true
            raise
    elif UpGameKeyEventHandler_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UpGameKeyEventHandler")
    UpGameKeyEventHandler_instanceValue

var UpGameKeyEventHandler_instanceArrayValue: JArray[UpGameKeyEventHandlerBase]
var UpGameKeyEventHandler_instanceArraySet = false
var UpGameKeyEventHandler_instanceArrayFailed = false
proc instanceArray*(t: typedesc[UpGameKeyEventHandler]): JArray[UpGameKeyEventHandlerBase] =
    if not UpGameKeyEventHandler_instanceArraySet:
        UpGameKeyEventHandler_instanceArraySet = true
        try:
            UpGameKeyEventHandler_instanceArrayValue = newJArrayFromRefs[UpGameKeyEventHandlerBase](newUpGameKeyEventHandlerBase(), newUpGameKeyEventHandlerBase(), newUpGameKeyEventHandlerBase(), newUpGameKeyEventHandlerBase(), newUpGameKeyEventHandlerBase(), newUpGameKeyEventHandlerBase())
        except JException:
            UpGameKeyEventHandler_instanceArrayFailed = true
            raise
    elif UpGameKeyEventHandler_instanceArrayFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UpGameKeyEventHandler")
    UpGameKeyEventHandler_instanceArrayValue


# Java field initializers run after the base initializer
proc initFieldsUpGameKeyEventHandler(this: UpGameKeyEventHandler) =
    this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance()
    discard

proc getInstance*(t: typedesc[UpGameKeyEventHandler]): UpGameKeyEventHandler {.discardable.} =
        return UpGameKeyEventHandler.instance

method getInstanceForDevice*(this: UpGameKeyEventHandler, deviceId: int32): UpGameKeyEventHandlerBase {.base, discardable.} =
        let playerInputId: int32 = this.playerInputIdFactory.getPlayerForDevice(deviceId)
        return UpGameKeyEventHandler.instanceArray[playerInputId]

method getInstanceForPlayer*(this: UpGameKeyEventHandler, playerInputId: int32): UpGameKeyEventHandlerBase {.base, discardable.} =
        return UpGameKeyEventHandler.instanceArray[playerInputId]

proc initUpGameKeyEventHandler*(this: UpGameKeyEventHandler) =
        initUpGameKeyEventHandlerBase(this)
        this.initFieldsUpGameKeyEventHandler()
        discard

proc newUpGameKeyEventHandler*(): UpGameKeyEventHandler =
    result = jnewNamed(UpGameKeyEventHandler(), "org.allbinary.game.input.event.UpGameKeyEventHandler")
    initUpGameKeyEventHandler(result)

method removeAllListeners*(this: UpGameKeyEventHandler) =
        jSuperStatement(procCall(UpGameKeyEventHandlerBase(this).removeAllListeners()))
        block:
            var index: int32 = UpGameKeyEventHandler.instanceArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                UpGameKeyEventHandler.instanceArray[index].removeAllListeners()

method removeListenerSingleThreaded*(this: UpGameKeyEventHandler, eventListenerInterface: EventListenerInterface) =
        jSuperStatement(procCall(UpGameKeyEventHandlerBase(this).removeListenerSingleThreaded(eventListenerInterface)))
        block:
            var index: int32 = UpGameKeyEventHandler.instanceArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                UpGameKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface)

method removeListener*(this: UpGameKeyEventHandler, eventListenerInterface: EventListenerInterface) =
        jSuperStatement(procCall(UpGameKeyEventHandlerBase(this).removeListener(eventListenerInterface)))
        block:
            var index: int32 = UpGameKeyEventHandler.instanceArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                UpGameKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface)

when defined(jStaticCheck):
    proc jStaticCheckUpGameKeyEventHandler() {.used.} =
        discard UpGameKeyEventHandler.getInstance()
        discard UpGameKeyEventHandler.instance
        discard UpGameKeyEventHandler.instanceArray


when defined(jClinits):
    proc jclinitUpGameKeyEventHandler*() =
        discard UpGameKeyEventHandler.instance
        discard UpGameKeyEventHandler.instanceArray


when declared(newUpGameKeyEventHandlerHook0):
    newUpGameKeyEventHandlerHook0 = proc (): UpGameKeyEventHandlerBase = newUpGameKeyEventHandler()

