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
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SideScrollerAnimation* = ref object of JObject

proc newSideScrollerAnimation*(): SideScrollerAnimation
proc initSideScrollerAnimation*(this: SideScrollerAnimation)
method jump*(this: SideScrollerAnimation) {.base.}
method walk*(this: SideScrollerAnimation) {.base.}
method run*(this: SideScrollerAnimation)
method crouch*(this: SideScrollerAnimation) {.base.}



proc initSideScrollerAnimation*(this: SideScrollerAnimation) =
        discard
        discard

proc newSideScrollerAnimation*(): SideScrollerAnimation =
    result = jnewNamed(SideScrollerAnimation(), "org.allbinary.animation.SideScrollerAnimation")
    initSideScrollerAnimation(result)

method jump*(this: SideScrollerAnimation) {.base.} =
        discard

method walk*(this: SideScrollerAnimation) {.base.} =
        discard

method run*(this: SideScrollerAnimation) =
        discard

method crouch*(this: SideScrollerAnimation) {.base.} =
        discard

