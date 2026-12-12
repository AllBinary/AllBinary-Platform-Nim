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

type
    AbCrypt* = ref object of JObject

proc newAbCrypt*(algorithm: string, key: string): AbCrypt
proc initAbCrypt*(this: AbCrypt, algorithm: string, key: string)
method encrypt*(this: AbCrypt, array: JArray[int8]): JArray[int8] {.base, discardable.}
method decrypt*(this: AbCrypt, array: JArray[int8]): JArray[int8] {.base, discardable.}
method mutilate*(this: AbCrypt, array: JArray[int8]): JArray[int8] {.base, discardable.}



proc initAbCrypt*(this: AbCrypt, algorithm: string, key: string) =
        discard
        discard

proc newAbCrypt*(algorithm: string, key: string): AbCrypt =
    result = jnewNamed(AbCrypt(), "org.allbinary.logic.control.crypt.jcehelper.AbCrypt")
    initAbCrypt(result, algorithm, key)

method encrypt*(this: AbCrypt, array: JArray[int8]): JArray[int8] {.base, discardable.} =
        return nil

method decrypt*(this: AbCrypt, array: JArray[int8]): JArray[int8] {.base, discardable.} =
        return nil

method mutilate*(this: AbCrypt, array: JArray[int8]): JArray[int8] {.base, discardable.} =
        return nil

