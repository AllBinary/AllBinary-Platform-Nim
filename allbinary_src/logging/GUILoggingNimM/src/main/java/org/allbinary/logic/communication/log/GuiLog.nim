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
# package org.allbinary.logic.communication.log

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogFormatUtil as LogFormatUtilModule
export LogFormatUtilModule

type
    GuiLog* = ref object of JObject
        logFormatUtil*: LogFormatUtil
        commonStrings*: CommonStrings

proc newGuiLog*(): GuiLog
proc initGuiLog*(this: GuiLog)
proc getInstance*(t: typedesc[GuiLog]): GuiLog {.discardable.}
method showDialog*(this: GuiLog, msg: string) {.base.}
method put*(this: GuiLog, specialMessage: string, anyType: JObject, functionName: string): string {.base, discardable.}
method put*(this: GuiLog, specialMessage: string, anyType: JObject, functionName: string, exception: JException): string {.base, discardable.}
method put*(this: GuiLog, specialMessage: string, className: string, functionName: string): string {.base, discardable.}
method put*(this: GuiLog, specialMessage: string, className: string, functionName: string, exception: JException): string {.base, discardable.}

import org/allbinary/logic/communication/log/JDialog as JDialogModule
export JDialogModule
import org/allbinary/logic/communication/log/GridLayout as GridLayoutModule
export GridLayoutModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule

var GuiLog_instanceValue: GuiLog
var GuiLog_instanceSet = false
var GuiLog_instanceFailed = false
proc instance*(t: typedesc[GuiLog]): GuiLog =
    if not GuiLog_instanceSet:
        GuiLog_instanceSet = true
        try:
            GuiLog_instanceValue = newGuiLog()
        except JException:
            GuiLog_instanceFailed = true
            raise
    elif GuiLog_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GuiLog")
    GuiLog_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGuiLog(this: GuiLog) =
    this.logFormatUtil = LogFormatUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc getInstance*(t: typedesc[GuiLog]): GuiLog {.discardable.} =
        return GuiLog.instance

proc initGuiLog*(this: GuiLog) =
        this.initFieldsGuiLog()
        discard

proc newGuiLog*(): GuiLog =
    result = jnewNamed(GuiLog(), "org.allbinary.logic.communication.log.GuiLog")
    initGuiLog(result)

method showDialog*(this: GuiLog, msg: string) {.base.} =
        var error: JDialog = newJDialog()
        var size: int32 = jLength(msg) *% 9
        var x: int32 = size
        if x > 550:
            x = 550
        error.getContentPane().setLayout(newGridLayout(1, 1))
        if size > 255:
            var y: int32 = 550
            error.setSize(x, y)
            error.getContentPane().add(newJScrollPane(newJTextArea(msg)))
            discard
        elif size > 0:
            var y: int32 = 50
            error.setSize(x, y)
            error.getContentPane().add(newJScrollPane(newJLabel(msg)))
        error.show()

method put*(this: GuiLog, specialMessage: string, anyType: JObject, functionName: string): string {.base, discardable.} =
        return this.put(specialMessage, anyType, functionName, nil)

method put*(this: GuiLog, specialMessage: string, anyType: JObject, functionName: string, exception: JException): string {.base, discardable.} =
        try:
            var data: string = this.logFormatUtil.get(specialMessage, jClassName(anyType), functionName, exception)
            this.showDialog(data)
            echo jstr(data)
            return data
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "put", e)
            return "Logging Error"

method put*(this: GuiLog, specialMessage: string, className: string, functionName: string): string {.base, discardable.} =
        return this.put(specialMessage, className, functionName, nil)

method put*(this: GuiLog, specialMessage: string, className: string, functionName: string, exception: JException): string {.base, discardable.} =
        try:
            var data: string = this.logFormatUtil.get(specialMessage, className, functionName, exception)
            this.showDialog(data)
            echo jstr(data)
            return data
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "put", e)
            return "Logging Error"

when defined(jStaticCheck):
    proc jStaticCheckGuiLog() {.used.} =
        discard GuiLog.getInstance()
        discard GuiLog.instance


when defined(jClinits):
    proc jclinitGuiLog*() =
        discard GuiLog.instance


