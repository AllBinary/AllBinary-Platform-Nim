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
import org/allbinary/graphics/form/ItemPaintable as ItemPaintableModule
export ItemPaintableModule
import org/allbinary/graphics/form/ItemPaintableFactory as ItemPaintableFactoryModule
export ItemPaintableFactoryModule
import org/allbinary/graphics/form/PaintableForm as PaintableFormModule
export PaintableFormModule

type
    PreGameLockableFormPaintableFactory* = ref object of ItemPaintableFactory
        lockedIndex*: int32

proc newPreGameLockableFormPaintableFactory*(lockedIndex: int32): PreGameLockableFormPaintableFactory
proc initPreGameLockableFormPaintableFactory*(this: PreGameLockableFormPaintableFactory, lockedIndex: int32)
method getInstanceItemPaintable*(this: PreGameLockableFormPaintableFactory, paintableForm: PaintableForm): ItemPaintable {.discardable.}

import org/allbinary/graphics/form/ScrollCurrentSelectionForm as ScrollCurrentSelectionFormModule
export ScrollCurrentSelectionFormModule
import org/allbinary/game/displayable/canvas/PreGameLockablePaintable as PreGameLockablePaintableModule
export PreGameLockablePaintableModule


# Java field initializers run after the base initializer
proc initFieldsPreGameLockableFormPaintableFactory(this: PreGameLockableFormPaintableFactory) =
    
    discard

proc initPreGameLockableFormPaintableFactory*(this: PreGameLockableFormPaintableFactory, lockedIndex: int32) =
        initItemPaintableFactory(this)
        this.initFieldsPreGameLockableFormPaintableFactory()
        this.lockedIndex = lockedIndex

proc newPreGameLockableFormPaintableFactory*(lockedIndex: int32): PreGameLockableFormPaintableFactory =
    result = jnewNamed(PreGameLockableFormPaintableFactory(), "org.allbinary.game.displayable.canvas.PreGameLockableFormPaintableFactory")
    initPreGameLockableFormPaintableFactory(result, lockedIndex)

method getInstanceItemPaintable*(this: PreGameLockableFormPaintableFactory, paintableForm: PaintableForm): ItemPaintable {.discardable.} =
        return newPreGameLockablePaintable(ScrollCurrentSelectionForm(JObject(paintableForm)), this.lockedIndex)

when declared(newPreGameLockableFormPaintableFactoryHook1):
    newPreGameLockableFormPaintableFactoryHook1 = proc (lockedIndex: int32): ItemPaintableFactory = newPreGameLockableFormPaintableFactory(lockedIndex)

