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
# package org.allbinary.animation.transition.shake

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/animation/transition/shake/ShakeAnimationListener as ShakeAnimationListenerModule
export ShakeAnimationListenerModule

type
    NoShakeAnimationListener* = ref object of ShakeAnimationListener

proc newNoShakeAnimationListener*(): NoShakeAnimationListener


var NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticValue: ShakeAnimationListener
var NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticSet = false
var NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticFailed = false
proc NO_SHAKE_ANIMATION_LISTENERStatic*(t: typedesc[NoShakeAnimationListener]): ShakeAnimationListener =
    if not NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticSet:
        NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticSet = true
        try:
            NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticValue = newNoShakeAnimationListener()
        except JException:
            NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticFailed = true
            raise
    elif NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NoShakeAnimationListener")
    NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENERStaticValue


proc initNoShakeAnimationListener*(this: NoShakeAnimationListener) =
    initShakeAnimationListener(this)

proc newNoShakeAnimationListener*(): NoShakeAnimationListener =
    result = jnewNamed(NoShakeAnimationListener(), "org.allbinary.animation.transition.shake.NoShakeAnimationListener")
    initNoShakeAnimationListener(result)

when defined(jStaticCheck):
    proc jStaticCheckNoShakeAnimationListener() {.used.} =
        discard NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENERStatic


when defined(jClinits):
    proc jclinitNoShakeAnimationListener*() =
        discard NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENERStatic


when declared(newNoShakeAnimationListenerHook0):
    newNoShakeAnimationListenerHook0 = proc (): ShakeAnimationListener = newNoShakeAnimationListener()

