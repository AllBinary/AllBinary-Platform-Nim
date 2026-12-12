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
# package org.allbinary.logic.string

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule

type
    SpecialCharacterUtil* = ref object of JObject

proc newSpecialCharacterUtil*(): SpecialCharacterUtil
proc getHashMap*(t: typedesc[SpecialCharacterUtil]): HashMap {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/math/MathData as MathDataModule
export MathDataModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


proc initSpecialCharacterUtil*(this: SpecialCharacterUtil) =
    discard

proc newSpecialCharacterUtil*(): SpecialCharacterUtil =
    result = jnewNamed(SpecialCharacterUtil(), "org.allbinary.logic.string.SpecialCharacterUtil")
    initSpecialCharacterUtil(result)

proc getHashMap*(t: typedesc[SpecialCharacterUtil]): HashMap {.discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let commonPhoneStrings: CommonPhoneStrings = CommonPhoneStrings.getInstance()
        let stringUtil: StringUtil = StringUtil.getInstance()
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put("!", stringUtil.EMPTY_STRING)
        hashMap.put("@", stringUtil.EMPTY_STRING)
        hashMap.put(commonPhoneStrings.POUND, stringUtil.EMPTY_STRING)
        hashMap.put("$", stringUtil.EMPTY_STRING)
        hashMap.put("%", stringUtil.EMPTY_STRING)
        hashMap.put("^", stringUtil.EMPTY_STRING)
        hashMap.put(commonSeps.AMPERSAND, stringUtil.EMPTY_STRING)
        hashMap.put(commonPhoneStrings.STAR, stringUtil.EMPTY_STRING)
        hashMap.put(commonSeps.PARENTHESIS_OPEN, stringUtil.EMPTY_STRING)
        hashMap.put(commonSeps.PARENTHESIS_CLOSE, stringUtil.EMPTY_STRING)
        hashMap.put(commonSeps.DASH, stringUtil.EMPTY_STRING)
        hashMap.put(commonSeps.UNDERSCORE, stringUtil.EMPTY_STRING)
        hashMap.put(MathData.getInstance().PLUS, stringUtil.EMPTY_STRING)
        hashMap.put(commonSeps.EQUALS, stringUtil.EMPTY_STRING)
        hashMap.put("\\", stringUtil.EMPTY_STRING)
        hashMap.put("|", stringUtil.EMPTY_STRING)
        hashMap.put(AbPathData.getInstance().EXTENSION_SEP, stringUtil.EMPTY_STRING)
        hashMap.put(",", stringUtil.EMPTY_STRING)
        hashMap.put("<", stringUtil.EMPTY_STRING)
        hashMap.put(">", stringUtil.EMPTY_STRING)
        hashMap.put("?", stringUtil.EMPTY_STRING)
        hashMap.put(AbPathData.getInstance().SEPARATOR, stringUtil.EMPTY_STRING)
        hashMap.put("~", stringUtil.EMPTY_STRING)
        hashMap.put("`", stringUtil.EMPTY_STRING)
        return hashMap

when defined(jStaticCheck):
    proc jStaticCheckSpecialCharacterUtil() {.used.} =
        discard SpecialCharacterUtil.getHashMap()


