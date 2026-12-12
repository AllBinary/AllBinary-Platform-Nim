#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InitialJumpBehavior* = ref object of JObject

proc newInitialJumpBehavior*(): InitialJumpBehavior
method process*(this: InitialJumpBehavior) {.base.}



proc initInitialJumpBehavior*(this: InitialJumpBehavior) =
    discard

proc newInitialJumpBehavior*(): InitialJumpBehavior =
    result = jnewNamed(InitialJumpBehavior(), "org.allbinary.game.behavior.topview.InitialJumpBehavior")
    initInitialJumpBehavior(result)

method process*(this: InitialJumpBehavior) {.base.} =
        discard

