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
import java/lang/ClassLoader as ClassLoaderModule

type
    TestRemoteLogUtil* = ref object of JObject

proc newTestRemoteLogUtil*(): TestRemoteLogUtil
proc initTestRemoteLogUtil*(this: TestRemoteLogUtil)
proc main*(t: typedesc[TestRemoteLogUtil], args: JArray[string])

var TestRemoteLogUtil_PATHValue: string
var TestRemoteLogUtil_PATHSet = false
var TestRemoteLogUtil_PATHFailed = false
proc PATH*(t: typedesc[TestRemoteLogUtil]): string =
    if not TestRemoteLogUtil_PATHSet:
        TestRemoteLogUtil_PATHSet = true
        try:
            TestRemoteLogUtil_PATHValue = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
        except JException:
            TestRemoteLogUtil_PATHFailed = true
            raise
    elif TestRemoteLogUtil_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TestRemoteLogUtil")
    TestRemoteLogUtil_PATHValue

import org/allbinary/globals/Globals as GlobalsModule
export GlobalsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule


proc initTestRemoteLogUtil*(this: TestRemoteLogUtil) =
        Globals.getInstance().init(jClassName(this).getClassLoader(), TestRemoteLogUtil.PATH)
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.put(commonStrings.EXCEPTION, "Test", "TestClass", newJException("Exception", "Pretend Exception"))

proc newTestRemoteLogUtil*(): TestRemoteLogUtil =
    result = jnewNamed(TestRemoteLogUtil(), "org.allbinary.logic.communication.log.TestRemoteLogUtil")
    initTestRemoteLogUtil(result)

proc main*(t: typedesc[TestRemoteLogUtil], args: JArray[string]) =
        discard newTestRemoteLogUtil()

when defined(jStaticCheck):
    proc jStaticCheckTestRemoteLogUtil() {.used.} =
        TestRemoteLogUtil.main(default(JArray[string]))


