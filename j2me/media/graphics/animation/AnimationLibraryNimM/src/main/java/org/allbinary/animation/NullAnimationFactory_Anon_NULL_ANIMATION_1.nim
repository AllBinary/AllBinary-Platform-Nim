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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule

type
    NullAnimationFactory_Anon_NULL_ANIMATION_1* = ref object of Animation

proc newNullAnimationFactory_Anon_NULL_ANIMATION_1*(): NullAnimationFactory_Anon_NULL_ANIMATION_1
proc initNullAnimationFactory_Anon_NULL_ANIMATION_1*(this: NullAnimationFactory_Anon_NULL_ANIMATION_1)
method paintXY*(this: NullAnimationFactory_Anon_NULL_ANIMATION_1, graphics: Graphics, x: int32, y: int32)



proc initNullAnimationFactory_Anon_NULL_ANIMATION_1*(this: NullAnimationFactory_Anon_NULL_ANIMATION_1) =
        initAnimation(this)

proc newNullAnimationFactory_Anon_NULL_ANIMATION_1*(): NullAnimationFactory_Anon_NULL_ANIMATION_1 =
    result = jnewNamed(NullAnimationFactory_Anon_NULL_ANIMATION_1(), "org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1")
    initNullAnimationFactory_Anon_NULL_ANIMATION_1(result)

method paintXY*(this: NullAnimationFactory_Anon_NULL_ANIMATION_1, graphics: Graphics, x: int32, y: int32) =
        discard

when declared(newNullAnimationFactory_Anon_NULL_ANIMATION_1Hook0):
    newNullAnimationFactory_Anon_NULL_ANIMATION_1Hook0 = proc (): Animation = newNullAnimationFactory_Anon_NULL_ANIMATION_1()

