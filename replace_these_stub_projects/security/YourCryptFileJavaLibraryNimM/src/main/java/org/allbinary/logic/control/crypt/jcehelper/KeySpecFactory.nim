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
# package org.allbinary.logic.control.crypt.jcehelper

{.warning[UnusedImport]: off.}
import allbinary_java
import java/security/spec/KeySpec as KeySpecModule
export KeySpecModule

type
    KeySpecFactory* = ref object of JObject

proc newKeySpecFactory*(): KeySpecFactory
proc initKeySpecFactory*(this: KeySpecFactory)
proc getInstance*(t: typedesc[KeySpecFactory], algorithm: string, keyData: JArray[int8]): KeySpec {.discardable.}

var KeySpecFactory_DESValue: string
var KeySpecFactory_DESSet = false
proc DES*(t: typedesc[KeySpecFactory]): string =
    if not KeySpecFactory_DESSet:
        KeySpecFactory_DESSet = true
        KeySpecFactory_DESValue = "DES"
    KeySpecFactory_DESValue

var KeySpecFactory_DESEDEValue: string
var KeySpecFactory_DESEDESet = false
proc DESEDE*(t: typedesc[KeySpecFactory]): string =
    if not KeySpecFactory_DESEDESet:
        KeySpecFactory_DESEDESet = true
        KeySpecFactory_DESEDEValue = "DESede"
    KeySpecFactory_DESEDEValue



proc initKeySpecFactory*(this: KeySpecFactory) =
        discard
        discard

proc newKeySpecFactory*(): KeySpecFactory =
    result = KeySpecFactory()
    initKeySpecFactory(result)

proc getInstance*(t: typedesc[KeySpecFactory], algorithm: string, keyData: JArray[int8]): KeySpec {.discardable.} =
        return nil

when defined(jStaticCheck):
    proc jStaticCheckKeySpecFactory() {.used.} =
        discard KeySpecFactory.getInstance(default(string), default(JArray[int8]))


