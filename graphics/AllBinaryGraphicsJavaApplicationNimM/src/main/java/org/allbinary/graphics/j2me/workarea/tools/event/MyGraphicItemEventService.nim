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
# package org.allbinary.graphics.j2me.workarea.tools.event

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/EventListener as EventListenerModule
export EventListenerModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventListener as MyGraphicItemEventListenerModule
export MyGraphicItemEventListenerModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEvent as MyGraphicItemEventModule
export MyGraphicItemEventModule

type
    MyGraphicItemEventService* = ref object of JObject

proc newMyGraphicItemEventService*(): MyGraphicItemEventService
proc initMyGraphicItemEventService*(this: MyGraphicItemEventService)
proc addListener*(t: typedesc[MyGraphicItemEventService], listener: MyGraphicItemEventListener)
proc removeListener*(t: typedesc[MyGraphicItemEventService], listener: MyGraphicItemEventListener)
proc fire*(t: typedesc[MyGraphicItemEventService], evt: MyGraphicItemEvent)

var MyGraphicItemEventService_DELETEValue: string
var MyGraphicItemEventService_DELETESet = false
var MyGraphicItemEventService_DELETEFailed = false
proc DELETE*(t: typedesc[MyGraphicItemEventService]): string =
    if not MyGraphicItemEventService_DELETESet:
        MyGraphicItemEventService_DELETESet = true
        try:
            MyGraphicItemEventService_DELETEValue = "delete"
        except JException:
            MyGraphicItemEventService_DELETEFailed = true
            raise
    elif MyGraphicItemEventService_DELETEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyGraphicItemEventService")
    MyGraphicItemEventService_DELETEValue
proc `DELETE=`*(t: typedesc[MyGraphicItemEventService], value: string) =
    MyGraphicItemEventService_DELETESet = true
    MyGraphicItemEventService_DELETEValue = value

var MyGraphicItemEventService_DESELECTValue: string
var MyGraphicItemEventService_DESELECTSet = false
var MyGraphicItemEventService_DESELECTFailed = false
proc DESELECT*(t: typedesc[MyGraphicItemEventService]): string =
    if not MyGraphicItemEventService_DESELECTSet:
        MyGraphicItemEventService_DESELECTSet = true
        try:
            MyGraphicItemEventService_DESELECTValue = "deselect"
        except JException:
            MyGraphicItemEventService_DESELECTFailed = true
            raise
    elif MyGraphicItemEventService_DESELECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyGraphicItemEventService")
    MyGraphicItemEventService_DESELECTValue
proc `DESELECT=`*(t: typedesc[MyGraphicItemEventService], value: string) =
    MyGraphicItemEventService_DESELECTSet = true
    MyGraphicItemEventService_DESELECTValue = value

var MyGraphicItemEventService_SELECTValue: string
var MyGraphicItemEventService_SELECTSet = false
var MyGraphicItemEventService_SELECTFailed = false
proc SELECT*(t: typedesc[MyGraphicItemEventService]): string =
    if not MyGraphicItemEventService_SELECTSet:
        MyGraphicItemEventService_SELECTSet = true
        try:
            MyGraphicItemEventService_SELECTValue = "select"
        except JException:
            MyGraphicItemEventService_SELECTFailed = true
            raise
    elif MyGraphicItemEventService_SELECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyGraphicItemEventService")
    MyGraphicItemEventService_SELECTValue
proc `SELECT=`*(t: typedesc[MyGraphicItemEventService], value: string) =
    MyGraphicItemEventService_SELECTSet = true
    MyGraphicItemEventService_SELECTValue = value

var MyGraphicItemEventService_DUPLICATEValue: string
var MyGraphicItemEventService_DUPLICATESet = false
var MyGraphicItemEventService_DUPLICATEFailed = false
proc DUPLICATE*(t: typedesc[MyGraphicItemEventService]): string =
    if not MyGraphicItemEventService_DUPLICATESet:
        MyGraphicItemEventService_DUPLICATESet = true
        try:
            MyGraphicItemEventService_DUPLICATEValue = "duplicate"
        except JException:
            MyGraphicItemEventService_DUPLICATEFailed = true
            raise
    elif MyGraphicItemEventService_DUPLICATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyGraphicItemEventService")
    MyGraphicItemEventService_DUPLICATEValue
proc `DUPLICATE=`*(t: typedesc[MyGraphicItemEventService], value: string) =
    MyGraphicItemEventService_DUPLICATESet = true
    MyGraphicItemEventService_DUPLICATEValue = value

var MyGraphicItemEventService_ROTATEValue: string
var MyGraphicItemEventService_ROTATESet = false
var MyGraphicItemEventService_ROTATEFailed = false
proc ROTATE*(t: typedesc[MyGraphicItemEventService]): string =
    if not MyGraphicItemEventService_ROTATESet:
        MyGraphicItemEventService_ROTATESet = true
        try:
            MyGraphicItemEventService_ROTATEValue = "rotate"
        except JException:
            MyGraphicItemEventService_ROTATEFailed = true
            raise
    elif MyGraphicItemEventService_ROTATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyGraphicItemEventService")
    MyGraphicItemEventService_ROTATEValue
proc `ROTATE=`*(t: typedesc[MyGraphicItemEventService], value: string) =
    MyGraphicItemEventService_ROTATESet = true
    MyGraphicItemEventService_ROTATEValue = value


var MyGraphicItemEventService_listenerListValue: EventListenerList
var MyGraphicItemEventService_listenerListSet = false
var MyGraphicItemEventService_listenerListFailed = false
proc listenerList*(t: typedesc[MyGraphicItemEventService]): EventListenerList =
    if not MyGraphicItemEventService_listenerListSet:
        MyGraphicItemEventService_listenerListSet = true
        try:
            MyGraphicItemEventService_listenerListValue = newEventListenerList()
        except JException:
            MyGraphicItemEventService_listenerListFailed = true
            raise
    elif MyGraphicItemEventService_listenerListFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyGraphicItemEventService")
    MyGraphicItemEventService_listenerListValue
proc `listenerList=`*(t: typedesc[MyGraphicItemEventService], value: EventListenerList) =
    MyGraphicItemEventService_listenerListSet = true
    MyGraphicItemEventService_listenerListValue = value


proc initMyGraphicItemEventService*(this: MyGraphicItemEventService) =
        discard
        discard

proc newMyGraphicItemEventService*(): MyGraphicItemEventService =
    result = jnewNamed(MyGraphicItemEventService(), "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService")
    initMyGraphicItemEventService(result)

proc addListener*(t: typedesc[MyGraphicItemEventService], listener: MyGraphicItemEventListener) =
        MyGraphicItemEventService.listenerList.add(jCastString(jCastString(jClassName(listener))), EventListener(JObject(listener)))

proc removeListener*(t: typedesc[MyGraphicItemEventService], listener: MyGraphicItemEventListener) =
        MyGraphicItemEventService.listenerList.remove(jCastString(jCastString(jClassName(listener))), EventListener(JObject(listener)))

proc fire*(t: typedesc[MyGraphicItemEventService], evt: MyGraphicItemEvent) =
        var listeners: JArray[JObject] = MyGraphicItemEventService.listenerList.getListenerList()
        block:
            var i: int32 = 0
            while i < listeners.length:
                defer: i = i +% 2
                if listeners[i] == jClassName(listeners[i +% 1]):
                    if evt.getCommand().compareTo(MyGraphicItemEventService.SELECT) == 0:
                        (MyGraphicItemEventListener(JObject(listeners[i +% 1]))).highlight(evt)
                        discard
                    elif evt.getCommand().compareTo(MyGraphicItemEventService.DESELECT) == 0:
                        (MyGraphicItemEventListener(JObject(listeners[i +% 1]))).deselect(evt)
                        discard
                    elif evt.getCommand().compareTo(MyGraphicItemEventService.DELETE) == 0:
                        (MyGraphicItemEventListener(JObject(listeners[i +% 1]))).delete(evt)
                        discard
                    elif evt.getCommand().compareTo(MyGraphicItemEventService.DUPLICATE) == 0:
                        (MyGraphicItemEventListener(JObject(listeners[i +% 1]))).duplicate(evt)
                        discard
                    elif evt.getCommand().compareTo(MyGraphicItemEventService.ROTATE) == 0:
                        (MyGraphicItemEventListener(JObject(listeners[i +% 1]))).rotate(evt)

when defined(jStaticCheck):
    proc jStaticCheckMyGraphicItemEventService() {.used.} =
        MyGraphicItemEventService.addListener(default(MyGraphicItemEventListener))
        MyGraphicItemEventService.removeListener(default(MyGraphicItemEventListener))
        MyGraphicItemEventService.fire(default(MyGraphicItemEvent))
        discard MyGraphicItemEventService.listenerList


when defined(jClinits):
    proc jclinitMyGraphicItemEventService*() =
        discard MyGraphicItemEventService.listenerList


