#[
 
  AllBinary Open License Version 1
  Copyright (c) 2009 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GameInputMotionInfo* = ref object of JObject
        MAX_API*: int32
        MAX_POINTERS*: int32

proc newGameInputMotionInfo*(maxApi: int32, maxPointers: int32): GameInputMotionInfo
proc initGameInputMotionInfo*(this: GameInputMotionInfo, maxApi: int32, maxPointers: int32)



# Java field initializers run after the base initializer
proc initFieldsGameInputMotionInfo(this: GameInputMotionInfo) =
    
    
    discard

proc initGameInputMotionInfo*(this: GameInputMotionInfo, maxApi: int32, maxPointers: int32) =
        this.initFieldsGameInputMotionInfo()
        this.MAX_API = maxApi
        this.MAX_POINTERS = maxPointers

proc newGameInputMotionInfo*(maxApi: int32, maxPointers: int32): GameInputMotionInfo =
    result = jnewNamed(GameInputMotionInfo(), "org.allbinary.android.input.motion.GameInputMotionInfo")
    initGameInputMotionInfo(result, maxApi, maxPointers)

