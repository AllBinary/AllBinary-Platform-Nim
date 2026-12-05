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
# package org.allbinary.log

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    LOGGING* = ref object of JObject
        name*: string

proc newLOGGING*(value: string): LOGGING
proc initLOGGING*(this: LOGGING, value: string)
proc contains*(t: typedesc[LOGGING], logType: LOGGING): bool {.discardable.}
method toString*(this: LOGGING): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var LOGGING_loggingValue: BasicArrayList
var LOGGING_loggingSet = false
proc logging*(t: typedesc[LOGGING]): BasicArrayList =
    if not LOGGING_loggingSet:
        LOGGING_loggingSet = true
        LOGGING_loggingValue = newBasicArrayListD()
    LOGGING_loggingValue
proc `logging=`*(t: typedesc[LOGGING], value: BasicArrayList) =
    LOGGING_loggingSet = true
    LOGGING_loggingValue = value

var LOGGING_GRAPHICSPAINTValue: LOGGING
var LOGGING_GRAPHICSPAINTSet = false
proc GRAPHICSPAINT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_GRAPHICSPAINTSet:
        LOGGING_GRAPHICSPAINTSet = true
        LOGGING_GRAPHICSPAINTValue = newLOGGING("Graphics Paint")
    LOGGING_GRAPHICSPAINTValue

var LOGGING_GRAPHICSCREATIONValue: LOGGING
var LOGGING_GRAPHICSCREATIONSet = false
proc GRAPHICSCREATION*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_GRAPHICSCREATIONSet:
        LOGGING_GRAPHICSCREATIONSet = true
        LOGGING_GRAPHICSCREATIONValue = newLOGGING("Graphics Creation")
    LOGGING_GRAPHICSCREATIONValue

var LOGGING_GRAPHICSDELETIONValue: LOGGING
var LOGGING_GRAPHICSDELETIONSet = false
proc GRAPHICSDELETION*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_GRAPHICSDELETIONSet:
        LOGGING_GRAPHICSDELETIONSet = true
        LOGGING_GRAPHICSDELETIONValue = newLOGGING("Graphics Deletion")
    LOGGING_GRAPHICSDELETIONValue

var LOGGING_LOADINGERRORValue: LOGGING
var LOGGING_LOADINGERRORSet = false
proc LOADINGERROR*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_LOADINGERRORSet:
        LOGGING_LOADINGERRORSet = true
        LOGGING_LOADINGERRORValue = newLOGGING("Loading Error")
    LOGGING_LOADINGERRORValue

var LOGGING_MENUEVENTValue: LOGGING
var LOGGING_MENUEVENTSet = false
proc MENUEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_MENUEVENTSet:
        LOGGING_MENUEVENTSet = true
        LOGGING_MENUEVENTValue = newLOGGING("Menu Action Event")
    LOGGING_MENUEVENTValue

var LOGGING_MOUSEEVENTValue: LOGGING
var LOGGING_MOUSEEVENTSet = false
proc MOUSEEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_MOUSEEVENTSet:
        LOGGING_MOUSEEVENTSet = true
        LOGGING_MOUSEEVENTValue = newLOGGING("Mouse Action Event")
    LOGGING_MOUSEEVENTValue

var LOGGING_KEYEVENTValue: LOGGING
var LOGGING_KEYEVENTSet = false
proc KEYEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_KEYEVENTSet:
        LOGGING_KEYEVENTSet = true
        LOGGING_KEYEVENTValue = newLOGGING("Keyboard Action Event")
    LOGGING_KEYEVENTValue

var LOGGING_ACTIONEVENTValue: LOGGING
var LOGGING_ACTIONEVENTSet = false
proc ACTIONEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_ACTIONEVENTSet:
        LOGGING_ACTIONEVENTSet = true
        LOGGING_ACTIONEVENTValue = newLOGGING("Action Event")
    LOGGING_ACTIONEVENTValue

var LOGGING_ADJUSTMENTEVENTValue: LOGGING
var LOGGING_ADJUSTMENTEVENTSet = false
proc ADJUSTMENTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_ADJUSTMENTEVENTSet:
        LOGGING_ADJUSTMENTEVENTSet = true
        LOGGING_ADJUSTMENTEVENTValue = newLOGGING("Adjustment Action Event")
    LOGGING_ADJUSTMENTEVENTValue

var LOGGING_COMPONENTEVENTValue: LOGGING
var LOGGING_COMPONENTEVENTSet = false
proc COMPONENTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_COMPONENTEVENTSet:
        LOGGING_COMPONENTEVENTSet = true
        LOGGING_COMPONENTEVENTValue = newLOGGING("Component Action Event")
    LOGGING_COMPONENTEVENTValue

var LOGGING_CONTAINEREVENTValue: LOGGING
var LOGGING_CONTAINEREVENTSet = false
proc CONTAINEREVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_CONTAINEREVENTSet:
        LOGGING_CONTAINEREVENTSet = true
        LOGGING_CONTAINEREVENTValue = newLOGGING("Container Action Event")
    LOGGING_CONTAINEREVENTValue

var LOGGING_FOCUSEVENTValue: LOGGING
var LOGGING_FOCUSEVENTSet = false
proc FOCUSEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_FOCUSEVENTSet:
        LOGGING_FOCUSEVENTSet = true
        LOGGING_FOCUSEVENTValue = newLOGGING("Focus Action Event")
    LOGGING_FOCUSEVENTValue

var LOGGING_HIERARCHYEVENTValue: LOGGING
var LOGGING_HIERARCHYEVENTSet = false
proc HIERARCHYEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_HIERARCHYEVENTSet:
        LOGGING_HIERARCHYEVENTSet = true
        LOGGING_HIERARCHYEVENTValue = newLOGGING("Hierarchy Action Event")
    LOGGING_HIERARCHYEVENTValue

var LOGGING_INPUTEVENTValue: LOGGING
var LOGGING_INPUTEVENTSet = false
proc INPUTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_INPUTEVENTSet:
        LOGGING_INPUTEVENTSet = true
        LOGGING_INPUTEVENTValue = newLOGGING("Input Action Event")
    LOGGING_INPUTEVENTValue

var LOGGING_INVOCATIONEVENTValue: LOGGING
var LOGGING_INVOCATIONEVENTSet = false
proc INVOCATIONEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_INVOCATIONEVENTSet:
        LOGGING_INVOCATIONEVENTSet = true
        LOGGING_INVOCATIONEVENTValue = newLOGGING("Invocation Action Event")
    LOGGING_INVOCATIONEVENTValue

var LOGGING_ITEMEVENTValue: LOGGING
var LOGGING_ITEMEVENTSet = false
proc ITEMEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_ITEMEVENTSet:
        LOGGING_ITEMEVENTSet = true
        LOGGING_ITEMEVENTValue = newLOGGING("Item Action Event")
    LOGGING_ITEMEVENTValue

var LOGGING_PAINTEVENTValue: LOGGING
var LOGGING_PAINTEVENTSet = false
proc PAINTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_PAINTEVENTSet:
        LOGGING_PAINTEVENTSet = true
        LOGGING_PAINTEVENTValue = newLOGGING("Paint Action Event")
    LOGGING_PAINTEVENTValue

var LOGGING_TEXTEVENTValue: LOGGING
var LOGGING_TEXTEVENTSet = false
proc TEXTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_TEXTEVENTSet:
        LOGGING_TEXTEVENTSet = true
        LOGGING_TEXTEVENTValue = newLOGGING("Text Action Event")
    LOGGING_TEXTEVENTValue

var LOGGING_WINDOWEVENTValue: LOGGING
var LOGGING_WINDOWEVENTSet = false
proc WINDOWEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_WINDOWEVENTSet:
        LOGGING_WINDOWEVENTSet = true
        LOGGING_WINDOWEVENTValue = newLOGGING("Window Action Event")
    LOGGING_WINDOWEVENTValue


# Java field initializers run after the base initializer
proc initFieldsLOGGING(this: LOGGING) =
    
    discard

proc initLOGGING*(this: LOGGING, value: string) =
        this.initFieldsLOGGING()
        this.name = value
        LOGGING.logging.add(value)

proc newLOGGING*(value: string): LOGGING =
    result = LOGGING()
    initLOGGING(result, value)

proc contains*(t: typedesc[LOGGING], logType: LOGGING): bool {.discardable.} =
        return LOGGING.logging.contains(logType.toString())

method toString*(this: LOGGING): string {.discardable.} =
        return this.name

when defined(jStaticCheck):
    proc jStaticCheckLOGGING() {.used.} =
        discard LOGGING.contains(default(LOGGING))
        discard LOGGING.logging
        discard LOGGING.GRAPHICSPAINT
        discard LOGGING.GRAPHICSCREATION
        discard LOGGING.GRAPHICSDELETION
        discard LOGGING.LOADINGERROR
        discard LOGGING.MENUEVENT
        discard LOGGING.MOUSEEVENT
        discard LOGGING.KEYEVENT
        discard LOGGING.ACTIONEVENT
        discard LOGGING.ADJUSTMENTEVENT
        discard LOGGING.COMPONENTEVENT
        discard LOGGING.CONTAINEREVENT
        discard LOGGING.FOCUSEVENT
        discard LOGGING.HIERARCHYEVENT
        discard LOGGING.INPUTEVENT
        discard LOGGING.INVOCATIONEVENT
        discard LOGGING.ITEMEVENT
        discard LOGGING.PAINTEVENT
        discard LOGGING.TEXTEVENT
        discard LOGGING.WINDOWEVENT


