#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/generator/IdGeneratorEntityInterface as IdGeneratorEntityInterfaceModule
export IdGeneratorEntityInterfaceModule

type
    IdGeneratorEntityFactory* = ref object of JObject

proc newIdGeneratorEntityFactory*(): IdGeneratorEntityFactory
proc initIdGeneratorEntityFactory*(this: IdGeneratorEntityFactory)
proc getInstance*(t: typedesc[IdGeneratorEntityFactory]): IdGeneratorEntityInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/data/tables/generator/IdGeneratorEntity as IdGeneratorEntityModule
export IdGeneratorEntityModule


proc initIdGeneratorEntityFactory*(this: IdGeneratorEntityFactory) =
        discard
        discard

proc newIdGeneratorEntityFactory*(): IdGeneratorEntityFactory =
    result = jnewNamed(IdGeneratorEntityFactory(), "org.allbinary.data.tables.generator.IdGeneratorEntityFactory")
    initIdGeneratorEntityFactory(result)

proc getInstance*(t: typedesc[IdGeneratorEntityFactory]): IdGeneratorEntityInterface {.discardable.} =
        try:
            return IdGeneratorEntityInterface(JObject(newIdGeneratorEntity()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let logUtil: LogUtil = LogUtil.getInstance()
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, "ServerLicenseRequestEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckIdGeneratorEntityFactory() {.used.} =
        discard IdGeneratorEntityFactory.getInstance()


