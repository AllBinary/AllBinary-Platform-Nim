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
# package org.allbinary.logic.java.number

{.warning[UnusedImport]: off.}
import allbinary_java

type
    LongUtil* = ref object of JObject

proc newLongUtil*(): LongUtil
proc initLongUtil*(this: LongUtil)
proc fillIn*(t: typedesc[LongUtil], `end`: string): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/logic/java/number/LongData as LongDataModule
export LongDataModule


proc initLongUtil*(this: LongUtil) =
        discard
        discard

proc newLongUtil*(): LongUtil =
    result = jnewNamed(LongUtil(), "org.allbinary.logic.java.number.LongUtil")
    initLongUtil(result)

proc fillIn*(t: typedesc[LongUtil], `end`: string): string {.discardable.} =
        let frameStringBuffer: StringMaker = newStringMaker()
        if frameStringBuffer.length() < LongData.MAX_LONG_LENGTH:
            let commonPhoneStrings: CommonPhoneStrings = CommonPhoneStrings.getInstance()
            let size: int32 = LongData.MAX_LONG_LENGTH -% frameStringBuffer.length()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    frameStringBuffer.append(commonPhoneStrings.ZERO)
        frameStringBuffer.append(`end`)
        return frameStringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckLongUtil() {.used.} =
        discard LongUtil.fillIn(default(string))


