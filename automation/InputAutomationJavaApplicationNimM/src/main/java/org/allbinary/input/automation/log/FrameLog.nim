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
# package org.allbinary.input.automation.log

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/io/File as FileModule
export FileModule
import java/io/FileOutputStream as FileOutputStreamModule
export FileOutputStreamModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

type
    FrameLog* = ref object of JObject
        frame*: int64
        infoStringBuffer*: StringMaker
        actionsStringBuffer*: StringMaker

proc newFrameLog*(frame: int64): FrameLog
proc initFrameLog*(this: FrameLog, frame: int64)
method addInfo*(this: FrameLog, infoString: string) {.base.}
method addActions*(this: FrameLog, vectorOfStrings: BasicArrayList) {.base.}
method addAction*(this: FrameLog, action: string) {.base.}
method write*(this: FrameLog) {.base.}
method getFrame*(this: FrameLog): int64 {.base, discardable.}

import org/allbinary/input/automation/ImageOutputData as ImageOutputDataModule
export ImageOutputDataModule
import org/allbinary/logic/java/number/LongUtil as LongUtilModule
export LongUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule

var FrameLog_frameBytesValue: JArray[int8]
var FrameLog_frameBytesSet = false
proc frameBytes*(t: typedesc[FrameLog]): JArray[int8] =
    if not FrameLog_frameBytesSet:
        FrameLog_frameBytesSet = true
        FrameLog_frameBytesValue = jGetBytes(jNewString("Frame: "))
    FrameLog_frameBytesValue
proc `frameBytes=`*(t: typedesc[FrameLog], value: JArray[int8]) =
    FrameLog_frameBytesSet = true
    FrameLog_frameBytesValue = value

var FrameLog_infoValue: JArray[int8]
var FrameLog_infoSet = false
proc info*(t: typedesc[FrameLog]): JArray[int8] =
    if not FrameLog_infoSet:
        FrameLog_infoSet = true
        FrameLog_infoValue = jGetBytes(jNewString("Info: \n"))
    FrameLog_infoValue
proc `info=`*(t: typedesc[FrameLog], value: JArray[int8]) =
    FrameLog_infoSet = true
    FrameLog_infoValue = value

var FrameLog_actionsValue: JArray[int8]
var FrameLog_actionsSet = false
proc actions*(t: typedesc[FrameLog]): JArray[int8] =
    if not FrameLog_actionsSet:
        FrameLog_actionsSet = true
        FrameLog_actionsValue = jGetBytes(jNewString("Actions: \n"))
    FrameLog_actionsValue
proc `actions=`*(t: typedesc[FrameLog], value: JArray[int8]) =
    FrameLog_actionsSet = true
    FrameLog_actionsValue = value


# Java field initializers run after the base initializer
proc initFieldsFrameLog(this: FrameLog) =
    
    this.infoStringBuffer = newStringMaker()
    this.actionsStringBuffer = newStringMaker()
    discard

proc initFrameLog*(this: FrameLog, frame: int64) =
        this.initFieldsFrameLog()
        this.frame = frame

proc newFrameLog*(frame: int64): FrameLog =
    result = FrameLog()
    initFrameLog(result, frame)

method addInfo*(this: FrameLog, infoString: string) {.base.} =
        this.infoStringBuffer.append(infoString)

method addActions*(this: FrameLog, vectorOfStrings: BasicArrayList) {.base.} =
        let size: int32 = vectorOfStrings.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.addAction(jstr(vectorOfStrings.get(index)))

method addAction*(this: FrameLog, action: string) {.base.} =
        this.actionsStringBuffer.append(action)
        this.actionsStringBuffer.append(CommonSeps.getInstance().NEW_LINE)

method write*(this: FrameLog) {.base.} =
        var filePathStringBuffer: StringMaker = newStringMaker()
        filePathStringBuffer.append(ImageOutputData.SAVE_PATH)
        filePathStringBuffer.append(LongUtil.fillIn(this.frame.toString()))
        filePathStringBuffer.append(".txt")
        var filePath: string = filePathStringBuffer.toString()
        var fileOutputStream: FileOutputStream = newFileOutputStream(newJFile(filePath))
        fileOutputStream.write(FrameLog.frameBytes)
        fileOutputStream.write(jGetBytes(this.getFrame().toString()))
        fileOutputStream.write(uint16(ord('\n')))
        fileOutputStream.write(FrameLog.info)
        fileOutputStream.write(jGetBytes(this.infoStringBuffer.toString()))
        fileOutputStream.write(uint16(ord('\n')))
        fileOutputStream.write(FrameLog.actions)
        fileOutputStream.write(jGetBytes(this.actionsStringBuffer.toString()))
        fileOutputStream.close()

method getFrame*(this: FrameLog): int64 {.base, discardable.} =
        return this.frame

when defined(jStaticCheck):
    proc jStaticCheckFrameLog() {.used.} =
        discard FrameLog.frameBytes
        discard FrameLog.info
        discard FrameLog.actions


