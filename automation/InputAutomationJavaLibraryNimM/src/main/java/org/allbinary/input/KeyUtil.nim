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
# package org.allbinary.input

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule

type
    KeyUtil* = ref object of JObject

proc newKeyUtil*(): KeyUtil
proc initKeyUtil*(this: KeyUtil)
proc isNormallyDisplayed*(t: typedesc[KeyUtil], keyCode: int32): bool {.discardable.}



proc initKeyUtil*(this: KeyUtil) =
        discard
        discard

proc newKeyUtil*(): KeyUtil =
    result = jnewNamed(KeyUtil(), "org.allbinary.input.KeyUtil")
    initKeyUtil(result)

proc isNormallyDisplayed*(t: typedesc[KeyUtil], keyCode: int32): bool {.discardable.} =
        let jswitch_N65656 = keyCode
        if jswitch_N65656 == KeyEvent.VK_SPACE or jswitch_N65656 == KeyEvent.VK_COMMA or jswitch_N65656 == KeyEvent.VK_MINUS or jswitch_N65656 == KeyEvent.VK_PERIOD or jswitch_N65656 == KeyEvent.VK_SLASH or jswitch_N65656 == KeyEvent.VK_0 or jswitch_N65656 == KeyEvent.VK_1 or jswitch_N65656 == KeyEvent.VK_2 or jswitch_N65656 == KeyEvent.VK_3 or jswitch_N65656 == KeyEvent.VK_4 or jswitch_N65656 == KeyEvent.VK_5 or jswitch_N65656 == KeyEvent.VK_6 or jswitch_N65656 == KeyEvent.VK_7 or jswitch_N65656 == KeyEvent.VK_8 or jswitch_N65656 == KeyEvent.VK_9 or jswitch_N65656 == KeyEvent.VK_SEMICOLON or jswitch_N65656 == KeyEvent.VK_EQUALS or jswitch_N65656 == KeyEvent.VK_A or jswitch_N65656 == KeyEvent.VK_B or jswitch_N65656 == KeyEvent.VK_C or jswitch_N65656 == KeyEvent.VK_D or jswitch_N65656 == KeyEvent.VK_E or jswitch_N65656 == KeyEvent.VK_F or jswitch_N65656 == KeyEvent.VK_G or jswitch_N65656 == KeyEvent.VK_H or jswitch_N65656 == KeyEvent.VK_I or jswitch_N65656 == KeyEvent.VK_J or jswitch_N65656 == KeyEvent.VK_K or jswitch_N65656 == KeyEvent.VK_L or jswitch_N65656 == KeyEvent.VK_M or jswitch_N65656 == KeyEvent.VK_N or jswitch_N65656 == KeyEvent.VK_O or jswitch_N65656 == KeyEvent.VK_P or jswitch_N65656 == KeyEvent.VK_Q or jswitch_N65656 == KeyEvent.VK_R or jswitch_N65656 == KeyEvent.VK_S or jswitch_N65656 == KeyEvent.VK_T or jswitch_N65656 == KeyEvent.VK_U or jswitch_N65656 == KeyEvent.VK_V or jswitch_N65656 == KeyEvent.VK_W or jswitch_N65656 == KeyEvent.VK_X or jswitch_N65656 == KeyEvent.VK_Y or jswitch_N65656 == KeyEvent.VK_Z or jswitch_N65656 == KeyEvent.VK_OPEN_BRACKET or jswitch_N65656 == KeyEvent.VK_BACK_SLASH or jswitch_N65656 == KeyEvent.VK_CLOSE_BRACKET or jswitch_N65656 == KeyEvent.VK_NUMPAD0 or jswitch_N65656 == KeyEvent.VK_NUMPAD1 or jswitch_N65656 == KeyEvent.VK_NUMPAD2 or jswitch_N65656 == KeyEvent.VK_NUMPAD3 or jswitch_N65656 == KeyEvent.VK_NUMPAD4 or jswitch_N65656 == KeyEvent.VK_NUMPAD5 or jswitch_N65656 == KeyEvent.VK_NUMPAD6 or jswitch_N65656 == KeyEvent.VK_NUMPAD7 or jswitch_N65656 == KeyEvent.VK_NUMPAD8 or jswitch_N65656 == KeyEvent.VK_NUMPAD9 or jswitch_N65656 == KeyEvent.VK_MULTIPLY or jswitch_N65656 == KeyEvent.VK_ADD or jswitch_N65656 == KeyEvent.VK_SEPARATER or jswitch_N65656 == KeyEvent.VK_SUBTRACT or jswitch_N65656 == KeyEvent.VK_DECIMAL or jswitch_N65656 == KeyEvent.VK_DIVIDE:
                return true
        else:
                return false

when defined(jStaticCheck):
    proc jStaticCheckKeyUtil() {.used.} =
        discard KeyUtil.isNormallyDisplayed(default(int32))


