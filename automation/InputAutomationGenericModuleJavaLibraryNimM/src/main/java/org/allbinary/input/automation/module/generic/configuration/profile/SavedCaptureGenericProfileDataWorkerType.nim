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
# package org.allbinary.input.automation.module.generic.configuration.profile

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType as GenericProfileDataWorkerTypeModule
export GenericProfileDataWorkerTypeModule

type
    SavedCaptureGenericProfileDataWorkerType* = ref object of GenericProfileDataWorkerType
        path*: string
        lastFrame*: int32

proc newSavedCaptureGenericProfileDataWorkerType*(name: string, path: string, lastFrame: int32): SavedCaptureGenericProfileDataWorkerType
proc initSavedCaptureGenericProfileDataWorkerType*(this: SavedCaptureGenericProfileDataWorkerType, name: string, path: string, lastFrame: int32)
method getPath*(this: SavedCaptureGenericProfileDataWorkerType): string {.base, discardable.}
method setPath*(this: SavedCaptureGenericProfileDataWorkerType, path: string) {.base.}
method getLastFrame*(this: SavedCaptureGenericProfileDataWorkerType): int32 {.base, discardable.}
method setLastFrame*(this: SavedCaptureGenericProfileDataWorkerType, lastFrame: int32) {.base.}

import org/allbinary/input/media/image/InputImageType as InputImageTypeModule
export InputImageTypeModule

var SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTUREValue: SavedCaptureGenericProfileDataWorkerType
var SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURESet = false
var SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTUREFailed = false
proc SAVED_CAPTURE*(t: typedesc[SavedCaptureGenericProfileDataWorkerType]): SavedCaptureGenericProfileDataWorkerType =
    if not SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURESet:
        SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURESet = true
        try:
            SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTUREValue = newSavedCaptureGenericProfileDataWorkerType(jstr("Saved ") & jstr(InputImageType.CAPTURE.getName()), "c:\\share\\captures\\2\\", 100)
        except JException:
            SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTUREFailed = true
            raise
    elif SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTUREFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SavedCaptureGenericProfileDataWorkerType")
    SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTUREValue
proc `SAVED_CAPTURE=`*(t: typedesc[SavedCaptureGenericProfileDataWorkerType], value: SavedCaptureGenericProfileDataWorkerType) =
    SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURESet = true
    SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTUREValue = value


# Java field initializers run after the base initializer
proc initFieldsSavedCaptureGenericProfileDataWorkerType(this: SavedCaptureGenericProfileDataWorkerType) =
    this.path = ""
    this.lastFrame = 0
    discard

proc initSavedCaptureGenericProfileDataWorkerType*(this: SavedCaptureGenericProfileDataWorkerType, name: string, path: string, lastFrame: int32) =
        initGenericProfileDataWorkerType(this, name)
        this.initFieldsSavedCaptureGenericProfileDataWorkerType()
        this.setPath(path)
        this.setLastFrame(lastFrame)

proc newSavedCaptureGenericProfileDataWorkerType*(name: string, path: string, lastFrame: int32): SavedCaptureGenericProfileDataWorkerType =
    result = jnewNamed(SavedCaptureGenericProfileDataWorkerType(), "org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType")
    initSavedCaptureGenericProfileDataWorkerType(result, name, path, lastFrame)

method getPath*(this: SavedCaptureGenericProfileDataWorkerType): string {.base, discardable.} =
        return this.path

method setPath*(this: SavedCaptureGenericProfileDataWorkerType, path: string) {.base.} =
        this.path = path

method getLastFrame*(this: SavedCaptureGenericProfileDataWorkerType): int32 {.base, discardable.} =
        return this.lastFrame

method setLastFrame*(this: SavedCaptureGenericProfileDataWorkerType, lastFrame: int32) {.base.} =
        this.lastFrame = lastFrame

when defined(jStaticCheck):
    proc jStaticCheckSavedCaptureGenericProfileDataWorkerType() {.used.} =
        discard SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE


when defined(jClinits):
    proc jclinitSavedCaptureGenericProfileDataWorkerType*() =
        discard SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE


when declared(newSavedCaptureGenericProfileDataWorkerTypeHook3):
    newSavedCaptureGenericProfileDataWorkerTypeHook3 = proc (name: string, path: string, lastFrame: int32): GenericProfileDataWorkerType = newSavedCaptureGenericProfileDataWorkerType(name, path, lastFrame)

