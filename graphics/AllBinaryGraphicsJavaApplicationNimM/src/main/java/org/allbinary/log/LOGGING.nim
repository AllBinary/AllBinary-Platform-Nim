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
var LOGGING_loggingFailed = false
proc logging*(t: typedesc[LOGGING]): BasicArrayList =
    if not LOGGING_loggingSet:
        LOGGING_loggingSet = true
        try:
            LOGGING_loggingValue = newBasicArrayListD()
        except JException:
            LOGGING_loggingFailed = true
            raise
    elif LOGGING_loggingFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_loggingValue
proc `logging=`*(t: typedesc[LOGGING], value: BasicArrayList) =
    LOGGING_loggingSet = true
    LOGGING_loggingValue = value

var LOGGING_GRAPHICSPAINTValue: LOGGING
var LOGGING_GRAPHICSPAINTSet = false
var LOGGING_GRAPHICSPAINTFailed = false
proc GRAPHICSPAINT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_GRAPHICSPAINTSet:
        LOGGING_GRAPHICSPAINTSet = true
        try:
            LOGGING_GRAPHICSPAINTValue = newLOGGING("Graphics Paint")
        except JException:
            LOGGING_GRAPHICSPAINTFailed = true
            raise
    elif LOGGING_GRAPHICSPAINTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_GRAPHICSPAINTValue

var LOGGING_GRAPHICSCREATIONValue: LOGGING
var LOGGING_GRAPHICSCREATIONSet = false
var LOGGING_GRAPHICSCREATIONFailed = false
proc GRAPHICSCREATION*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_GRAPHICSCREATIONSet:
        LOGGING_GRAPHICSCREATIONSet = true
        try:
            LOGGING_GRAPHICSCREATIONValue = newLOGGING("Graphics Creation")
        except JException:
            LOGGING_GRAPHICSCREATIONFailed = true
            raise
    elif LOGGING_GRAPHICSCREATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_GRAPHICSCREATIONValue

var LOGGING_GRAPHICSDELETIONValue: LOGGING
var LOGGING_GRAPHICSDELETIONSet = false
var LOGGING_GRAPHICSDELETIONFailed = false
proc GRAPHICSDELETION*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_GRAPHICSDELETIONSet:
        LOGGING_GRAPHICSDELETIONSet = true
        try:
            LOGGING_GRAPHICSDELETIONValue = newLOGGING("Graphics Deletion")
        except JException:
            LOGGING_GRAPHICSDELETIONFailed = true
            raise
    elif LOGGING_GRAPHICSDELETIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_GRAPHICSDELETIONValue

var LOGGING_LOADINGERRORValue: LOGGING
var LOGGING_LOADINGERRORSet = false
var LOGGING_LOADINGERRORFailed = false
proc LOADINGERROR*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_LOADINGERRORSet:
        LOGGING_LOADINGERRORSet = true
        try:
            LOGGING_LOADINGERRORValue = newLOGGING("Loading Error")
        except JException:
            LOGGING_LOADINGERRORFailed = true
            raise
    elif LOGGING_LOADINGERRORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_LOADINGERRORValue

var LOGGING_MENUEVENTValue: LOGGING
var LOGGING_MENUEVENTSet = false
var LOGGING_MENUEVENTFailed = false
proc MENUEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_MENUEVENTSet:
        LOGGING_MENUEVENTSet = true
        try:
            LOGGING_MENUEVENTValue = newLOGGING("Menu Action Event")
        except JException:
            LOGGING_MENUEVENTFailed = true
            raise
    elif LOGGING_MENUEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_MENUEVENTValue

var LOGGING_MOUSEEVENTValue: LOGGING
var LOGGING_MOUSEEVENTSet = false
var LOGGING_MOUSEEVENTFailed = false
proc MOUSEEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_MOUSEEVENTSet:
        LOGGING_MOUSEEVENTSet = true
        try:
            LOGGING_MOUSEEVENTValue = newLOGGING("Mouse Action Event")
        except JException:
            LOGGING_MOUSEEVENTFailed = true
            raise
    elif LOGGING_MOUSEEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_MOUSEEVENTValue

var LOGGING_KEYEVENTValue: LOGGING
var LOGGING_KEYEVENTSet = false
var LOGGING_KEYEVENTFailed = false
proc KEYEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_KEYEVENTSet:
        LOGGING_KEYEVENTSet = true
        try:
            LOGGING_KEYEVENTValue = newLOGGING("Keyboard Action Event")
        except JException:
            LOGGING_KEYEVENTFailed = true
            raise
    elif LOGGING_KEYEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_KEYEVENTValue

var LOGGING_ACTIONEVENTValue: LOGGING
var LOGGING_ACTIONEVENTSet = false
var LOGGING_ACTIONEVENTFailed = false
proc ACTIONEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_ACTIONEVENTSet:
        LOGGING_ACTIONEVENTSet = true
        try:
            LOGGING_ACTIONEVENTValue = newLOGGING("Action Event")
        except JException:
            LOGGING_ACTIONEVENTFailed = true
            raise
    elif LOGGING_ACTIONEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_ACTIONEVENTValue

var LOGGING_ADJUSTMENTEVENTValue: LOGGING
var LOGGING_ADJUSTMENTEVENTSet = false
var LOGGING_ADJUSTMENTEVENTFailed = false
proc ADJUSTMENTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_ADJUSTMENTEVENTSet:
        LOGGING_ADJUSTMENTEVENTSet = true
        try:
            LOGGING_ADJUSTMENTEVENTValue = newLOGGING("Adjustment Action Event")
        except JException:
            LOGGING_ADJUSTMENTEVENTFailed = true
            raise
    elif LOGGING_ADJUSTMENTEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_ADJUSTMENTEVENTValue

var LOGGING_COMPONENTEVENTValue: LOGGING
var LOGGING_COMPONENTEVENTSet = false
var LOGGING_COMPONENTEVENTFailed = false
proc COMPONENTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_COMPONENTEVENTSet:
        LOGGING_COMPONENTEVENTSet = true
        try:
            LOGGING_COMPONENTEVENTValue = newLOGGING("Component Action Event")
        except JException:
            LOGGING_COMPONENTEVENTFailed = true
            raise
    elif LOGGING_COMPONENTEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_COMPONENTEVENTValue

var LOGGING_CONTAINEREVENTValue: LOGGING
var LOGGING_CONTAINEREVENTSet = false
var LOGGING_CONTAINEREVENTFailed = false
proc CONTAINEREVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_CONTAINEREVENTSet:
        LOGGING_CONTAINEREVENTSet = true
        try:
            LOGGING_CONTAINEREVENTValue = newLOGGING("Container Action Event")
        except JException:
            LOGGING_CONTAINEREVENTFailed = true
            raise
    elif LOGGING_CONTAINEREVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_CONTAINEREVENTValue

var LOGGING_FOCUSEVENTValue: LOGGING
var LOGGING_FOCUSEVENTSet = false
var LOGGING_FOCUSEVENTFailed = false
proc FOCUSEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_FOCUSEVENTSet:
        LOGGING_FOCUSEVENTSet = true
        try:
            LOGGING_FOCUSEVENTValue = newLOGGING("Focus Action Event")
        except JException:
            LOGGING_FOCUSEVENTFailed = true
            raise
    elif LOGGING_FOCUSEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_FOCUSEVENTValue

var LOGGING_HIERARCHYEVENTValue: LOGGING
var LOGGING_HIERARCHYEVENTSet = false
var LOGGING_HIERARCHYEVENTFailed = false
proc HIERARCHYEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_HIERARCHYEVENTSet:
        LOGGING_HIERARCHYEVENTSet = true
        try:
            LOGGING_HIERARCHYEVENTValue = newLOGGING("Hierarchy Action Event")
        except JException:
            LOGGING_HIERARCHYEVENTFailed = true
            raise
    elif LOGGING_HIERARCHYEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_HIERARCHYEVENTValue

var LOGGING_INPUTEVENTValue: LOGGING
var LOGGING_INPUTEVENTSet = false
var LOGGING_INPUTEVENTFailed = false
proc INPUTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_INPUTEVENTSet:
        LOGGING_INPUTEVENTSet = true
        try:
            LOGGING_INPUTEVENTValue = newLOGGING("Input Action Event")
        except JException:
            LOGGING_INPUTEVENTFailed = true
            raise
    elif LOGGING_INPUTEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_INPUTEVENTValue

var LOGGING_INVOCATIONEVENTValue: LOGGING
var LOGGING_INVOCATIONEVENTSet = false
var LOGGING_INVOCATIONEVENTFailed = false
proc INVOCATIONEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_INVOCATIONEVENTSet:
        LOGGING_INVOCATIONEVENTSet = true
        try:
            LOGGING_INVOCATIONEVENTValue = newLOGGING("Invocation Action Event")
        except JException:
            LOGGING_INVOCATIONEVENTFailed = true
            raise
    elif LOGGING_INVOCATIONEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_INVOCATIONEVENTValue

var LOGGING_ITEMEVENTValue: LOGGING
var LOGGING_ITEMEVENTSet = false
var LOGGING_ITEMEVENTFailed = false
proc ITEMEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_ITEMEVENTSet:
        LOGGING_ITEMEVENTSet = true
        try:
            LOGGING_ITEMEVENTValue = newLOGGING("Item Action Event")
        except JException:
            LOGGING_ITEMEVENTFailed = true
            raise
    elif LOGGING_ITEMEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_ITEMEVENTValue

var LOGGING_PAINTEVENTValue: LOGGING
var LOGGING_PAINTEVENTSet = false
var LOGGING_PAINTEVENTFailed = false
proc PAINTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_PAINTEVENTSet:
        LOGGING_PAINTEVENTSet = true
        try:
            LOGGING_PAINTEVENTValue = newLOGGING("Paint Action Event")
        except JException:
            LOGGING_PAINTEVENTFailed = true
            raise
    elif LOGGING_PAINTEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_PAINTEVENTValue

var LOGGING_TEXTEVENTValue: LOGGING
var LOGGING_TEXTEVENTSet = false
var LOGGING_TEXTEVENTFailed = false
proc TEXTEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_TEXTEVENTSet:
        LOGGING_TEXTEVENTSet = true
        try:
            LOGGING_TEXTEVENTValue = newLOGGING("Text Action Event")
        except JException:
            LOGGING_TEXTEVENTFailed = true
            raise
    elif LOGGING_TEXTEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_TEXTEVENTValue

var LOGGING_WINDOWEVENTValue: LOGGING
var LOGGING_WINDOWEVENTSet = false
var LOGGING_WINDOWEVENTFailed = false
proc WINDOWEVENT*(t: typedesc[LOGGING]): LOGGING =
    if not LOGGING_WINDOWEVENTSet:
        LOGGING_WINDOWEVENTSet = true
        try:
            LOGGING_WINDOWEVENTValue = newLOGGING("Window Action Event")
        except JException:
            LOGGING_WINDOWEVENTFailed = true
            raise
    elif LOGGING_WINDOWEVENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LOGGING")
    LOGGING_WINDOWEVENTValue


# Java field initializers run after the base initializer
proc initFieldsLOGGING(this: LOGGING) =
    
    discard

proc initLOGGING*(this: LOGGING, value: string) =
        this.initFieldsLOGGING()
        this.name = value
        LOGGING.logging.add(value)

proc newLOGGING*(value: string): LOGGING =
    result = jnewNamed(LOGGING(), "org.allbinary.log.LOGGING")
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


when defined(jClinits):
    proc jclinitLOGGING*() =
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


