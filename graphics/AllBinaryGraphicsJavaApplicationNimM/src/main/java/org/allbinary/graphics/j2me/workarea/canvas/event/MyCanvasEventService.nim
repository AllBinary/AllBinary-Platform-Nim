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
# package org.allbinary.graphics.j2me.workarea.canvas.event

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/EventListener as EventListenerModule
export EventListenerModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventListener as MyCanvasEventListenerModule
export MyCanvasEventListenerModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent as MyCanvasEventModule
export MyCanvasEventModule

type
    MyCanvasEventService* = ref object of JObject

proc newMyCanvasEventService*(): MyCanvasEventService
proc initMyCanvasEventService*(this: MyCanvasEventService)
proc addListener*(t: typedesc[MyCanvasEventService], listener: MyCanvasEventListener)
proc removeListener*(t: typedesc[MyCanvasEventService], listener: MyCanvasEventListener)
proc fire*(t: typedesc[MyCanvasEventService], evt: MyCanvasEvent)

var MyCanvasEventService_DELETEValue: string
var MyCanvasEventService_DELETESet = false
var MyCanvasEventService_DELETEFailed = false
proc DELETE*(t: typedesc[MyCanvasEventService]): string =
    if not MyCanvasEventService_DELETESet:
        MyCanvasEventService_DELETESet = true
        try:
            MyCanvasEventService_DELETEValue = "delete"
        except JException:
            MyCanvasEventService_DELETEFailed = true
            raise
    elif MyCanvasEventService_DELETEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_DELETEValue
proc `DELETE=`*(t: typedesc[MyCanvasEventService], value: string) =
    MyCanvasEventService_DELETESet = true
    MyCanvasEventService_DELETEValue = value

var MyCanvasEventService_DUPLICATEValue: string
var MyCanvasEventService_DUPLICATESet = false
var MyCanvasEventService_DUPLICATEFailed = false
proc DUPLICATE*(t: typedesc[MyCanvasEventService]): string =
    if not MyCanvasEventService_DUPLICATESet:
        MyCanvasEventService_DUPLICATESet = true
        try:
            MyCanvasEventService_DUPLICATEValue = "duplicate"
        except JException:
            MyCanvasEventService_DUPLICATEFailed = true
            raise
    elif MyCanvasEventService_DUPLICATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_DUPLICATEValue
proc `DUPLICATE=`*(t: typedesc[MyCanvasEventService], value: string) =
    MyCanvasEventService_DUPLICATESet = true
    MyCanvasEventService_DUPLICATEValue = value

var MyCanvasEventService_SELECTValue: string
var MyCanvasEventService_SELECTSet = false
var MyCanvasEventService_SELECTFailed = false
proc SELECT*(t: typedesc[MyCanvasEventService]): string =
    if not MyCanvasEventService_SELECTSet:
        MyCanvasEventService_SELECTSet = true
        try:
            MyCanvasEventService_SELECTValue = "select"
        except JException:
            MyCanvasEventService_SELECTFailed = true
            raise
    elif MyCanvasEventService_SELECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_SELECTValue
proc `SELECT=`*(t: typedesc[MyCanvasEventService], value: string) =
    MyCanvasEventService_SELECTSet = true
    MyCanvasEventService_SELECTValue = value

var MyCanvasEventService_ROTATEValue: string
var MyCanvasEventService_ROTATESet = false
var MyCanvasEventService_ROTATEFailed = false
proc ROTATE*(t: typedesc[MyCanvasEventService]): string =
    if not MyCanvasEventService_ROTATESet:
        MyCanvasEventService_ROTATESet = true
        try:
            MyCanvasEventService_ROTATEValue = "rotate"
        except JException:
            MyCanvasEventService_ROTATEFailed = true
            raise
    elif MyCanvasEventService_ROTATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_ROTATEValue
proc `ROTATE=`*(t: typedesc[MyCanvasEventService], value: string) =
    MyCanvasEventService_ROTATESet = true
    MyCanvasEventService_ROTATEValue = value

var MyCanvasEventService_EXPLODEValue: string
var MyCanvasEventService_EXPLODESet = false
var MyCanvasEventService_EXPLODEFailed = false
proc EXPLODE*(t: typedesc[MyCanvasEventService]): string =
    if not MyCanvasEventService_EXPLODESet:
        MyCanvasEventService_EXPLODESet = true
        try:
            MyCanvasEventService_EXPLODEValue = "explode"
        except JException:
            MyCanvasEventService_EXPLODEFailed = true
            raise
    elif MyCanvasEventService_EXPLODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_EXPLODEValue
proc `EXPLODE=`*(t: typedesc[MyCanvasEventService], value: string) =
    MyCanvasEventService_EXPLODESet = true
    MyCanvasEventService_EXPLODEValue = value

var MyCanvasEventService_AUTOEXPLODEValue: string
var MyCanvasEventService_AUTOEXPLODESet = false
var MyCanvasEventService_AUTOEXPLODEFailed = false
proc AUTOEXPLODE*(t: typedesc[MyCanvasEventService]): string =
    if not MyCanvasEventService_AUTOEXPLODESet:
        MyCanvasEventService_AUTOEXPLODESet = true
        try:
            MyCanvasEventService_AUTOEXPLODEValue = "autoExplode"
        except JException:
            MyCanvasEventService_AUTOEXPLODEFailed = true
            raise
    elif MyCanvasEventService_AUTOEXPLODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_AUTOEXPLODEValue
proc `AUTOEXPLODE=`*(t: typedesc[MyCanvasEventService], value: string) =
    MyCanvasEventService_AUTOEXPLODESet = true
    MyCanvasEventService_AUTOEXPLODEValue = value

var MyCanvasEventService_CENTERValue: string
var MyCanvasEventService_CENTERSet = false
var MyCanvasEventService_CENTERFailed = false
proc CENTER*(t: typedesc[MyCanvasEventService]): string =
    if not MyCanvasEventService_CENTERSet:
        MyCanvasEventService_CENTERSet = true
        try:
            MyCanvasEventService_CENTERValue = "center"
        except JException:
            MyCanvasEventService_CENTERFailed = true
            raise
    elif MyCanvasEventService_CENTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_CENTERValue
proc `CENTER=`*(t: typedesc[MyCanvasEventService], value: string) =
    MyCanvasEventService_CENTERSet = true
    MyCanvasEventService_CENTERValue = value


var MyCanvasEventService_listenerListValue: EventListenerList
var MyCanvasEventService_listenerListSet = false
var MyCanvasEventService_listenerListFailed = false
proc listenerList*(t: typedesc[MyCanvasEventService]): EventListenerList =
    if not MyCanvasEventService_listenerListSet:
        MyCanvasEventService_listenerListSet = true
        try:
            MyCanvasEventService_listenerListValue = newEventListenerList()
        except JException:
            MyCanvasEventService_listenerListFailed = true
            raise
    elif MyCanvasEventService_listenerListFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyCanvasEventService")
    MyCanvasEventService_listenerListValue
proc `listenerList=`*(t: typedesc[MyCanvasEventService], value: EventListenerList) =
    MyCanvasEventService_listenerListSet = true
    MyCanvasEventService_listenerListValue = value


proc initMyCanvasEventService*(this: MyCanvasEventService) =
        discard
        discard

proc newMyCanvasEventService*(): MyCanvasEventService =
    result = jnewNamed(MyCanvasEventService(), "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService")
    initMyCanvasEventService(result)

proc addListener*(t: typedesc[MyCanvasEventService], listener: MyCanvasEventListener) =
        MyCanvasEventService.listenerList.add(jCastString(jCastString(jClassName(listener))), EventListener(JObject(listener)))

proc removeListener*(t: typedesc[MyCanvasEventService], listener: MyCanvasEventListener) =
        MyCanvasEventService.listenerList.remove(jCastString(jCastString(jClassName(listener))), EventListener(JObject(listener)))

proc fire*(t: typedesc[MyCanvasEventService], evt: MyCanvasEvent) =
        var listeners: JArray[JObject] = MyCanvasEventService.listenerList.getListenerList()
        block:
            var i: int32 = 0
            while i < listeners.length:
                defer: i = i +% 2
                if listeners[i] == jClassName(listeners[i +% 1]):
                    if evt.getCommand().compareTo(MyCanvasEventService.DELETE) == 0:
                        (MyCanvasEventListener(JObject(listeners[i +% 1]))).delete(evt)
                        discard
                    elif evt.getCommand().compareTo(MyCanvasEventService.DUPLICATE) == 0:
                        (MyCanvasEventListener(JObject(listeners[i +% 1]))).duplicate(evt)
                        discard
                    elif evt.getCommand().compareTo(MyCanvasEventService.SELECT) == 0:
                        (MyCanvasEventListener(JObject(listeners[i +% 1]))).select(evt)
                        discard
                    elif evt.getCommand().compareTo(MyCanvasEventService.ROTATE) == 0:
                        (MyCanvasEventListener(JObject(listeners[i +% 1]))).rotate(evt)
                        discard
                    elif evt.getCommand().compareTo(MyCanvasEventService.EXPLODE) == 0:
                        (MyCanvasEventListener(JObject(listeners[i +% 1]))).explode(evt)
                        discard
                    elif evt.getCommand().compareTo(MyCanvasEventService.AUTOEXPLODE) == 0:
                        (MyCanvasEventListener(JObject(listeners[i +% 1]))).autoExplode(evt)
                        discard
                    elif evt.getCommand().compareTo(MyCanvasEventService.CENTER) == 0:
                        (MyCanvasEventListener(JObject(listeners[i +% 1]))).center(evt)

when defined(jStaticCheck):
    proc jStaticCheckMyCanvasEventService() {.used.} =
        MyCanvasEventService.addListener(default(MyCanvasEventListener))
        MyCanvasEventService.removeListener(default(MyCanvasEventListener))
        MyCanvasEventService.fire(default(MyCanvasEvent))
        discard MyCanvasEventService.listenerList


when defined(jClinits):
    proc jclinitMyCanvasEventService*() =
        discard MyCanvasEventService.listenerList


