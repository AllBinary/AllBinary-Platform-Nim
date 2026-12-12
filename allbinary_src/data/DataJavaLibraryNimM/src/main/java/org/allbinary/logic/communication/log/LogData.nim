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

type
    LogData* = ref object of JObject
        MAX*: int64
        extension*: string
        backupFileExt*: string
        ALLBINARY*: string
        NAME*: string
        DESCRIPTION*: string

proc newLogData*(): LogData

import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule


# Java field initializers run after the base initializer
proc initFieldsLogData(this: LogData) =
    this.MAX = 5000000'i64
    this.extension = "log"
    this.backupFileExt = jstr(jstr(jstr(AbPathData.getInstance().EXTENSION_SEP) & jstr("bak")) & jstr(AbPathData.getInstance().EXTENSION_SEP)) & jstr("txt")
    this.ALLBINARY = "allbinary"
    this.NAME = "LOG_NAME"
    this.DESCRIPTION = "LOG_DESCRIPTION"
    discard

proc initLogData*(this: LogData) =
    this.initFieldsLogData()

proc newLogData*(): LogData =
    result = jnewNamed(LogData(), "org.allbinary.logic.communication.log.LogData")
    initLogData(result)

