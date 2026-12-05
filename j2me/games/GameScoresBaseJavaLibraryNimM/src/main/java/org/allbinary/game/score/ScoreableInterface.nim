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
# package org.allbinary.game.score

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ScoreableInterface* = ref object of JObject

proc newScoreableInterface*(): ScoreableInterface = ScoreableInterface()



method getPoints*(this: ScoreableInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPoints")

method addPoints*(this: ScoreableInterface, points: int32) {.base.} =
        raise newJException("AbstractMethodError", "addPoints")

method removePoints*(this: ScoreableInterface, points: int32) {.base.} =
        raise newJException("AbstractMethodError", "removePoints")

