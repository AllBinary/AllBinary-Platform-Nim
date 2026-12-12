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
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/form/LockablePaintable as LockablePaintableModule
export LockablePaintableModule
import org/allbinary/graphics/form/ScrollCurrentSelectionForm as ScrollCurrentSelectionFormModule
export ScrollCurrentSelectionFormModule

type
    PreGameLockablePaintable* = ref object of LockablePaintable
        halfWidth*: int32
        paintableForm*: ScrollCurrentSelectionForm

proc newPreGameLockablePaintable*(paintableForm: ScrollCurrentSelectionForm, lockedIndex: int32): PreGameLockablePaintable
proc initPreGameLockablePaintable*(this: PreGameLockablePaintable, paintableForm: ScrollCurrentSelectionForm, lockedIndex: int32)
method paint*(this: PreGameLockablePaintable, graphics: Graphics, currentIndex: int32, x: int32, y: int32)
method getPaintableForm*(this: PreGameLockablePaintable): ScrollCurrentSelectionForm {.base, discardable.}

import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule
import org/allbinary/logic/system/security/licensing/LockedResources as LockedResourcesModule
export LockedResourcesModule
import org/allbinary/logic/system/security/licensing/LockedUtil as LockedUtilModule
export LockedUtilModule


# Java field initializers run after the base initializer
proc initFieldsPreGameLockablePaintable(this: PreGameLockablePaintable) =
    
    
    discard

proc initPreGameLockablePaintable*(this: PreGameLockablePaintable, paintableForm: ScrollCurrentSelectionForm, lockedIndex: int32) =
        initLockablePaintable(this, lockedIndex)
        this.initFieldsPreGameLockablePaintable()
        this.paintableForm = paintableForm
        this.halfWidth = GameFeatureImageCacheFactory.getInstance().getWithKey(LockedResources.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth() div 2

proc newPreGameLockablePaintable*(paintableForm: ScrollCurrentSelectionForm, lockedIndex: int32): PreGameLockablePaintable =
    result = jnewNamed(PreGameLockablePaintable(), "org.allbinary.game.displayable.canvas.PreGameLockablePaintable")
    initPreGameLockablePaintable(result, paintableForm, lockedIndex)

method paint*(this: PreGameLockablePaintable, graphics: Graphics, currentIndex: int32, x: int32, y: int32) =
        if LockedUtil.getInstance().isLocked() and this.getPaintableForm().getSelectedIndex() >= this.getLockedIndex():
            this.getAnimation().paintXY(graphics, this.getPaintableForm().getDx() -% this.halfWidth, this.getPaintableForm().getDy() +% 34)

method getPaintableForm*(this: PreGameLockablePaintable): ScrollCurrentSelectionForm {.base, discardable.} =
        return this.paintableForm

when declared(newPreGameLockablePaintableHook2):
    newPreGameLockablePaintableHook2 = proc (paintableForm: ScrollCurrentSelectionForm, lockedIndex: int32): LockablePaintable = newPreGameLockablePaintable(paintableForm, lockedIndex)

