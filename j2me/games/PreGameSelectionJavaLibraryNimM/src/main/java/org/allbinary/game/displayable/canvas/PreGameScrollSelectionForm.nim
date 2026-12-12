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
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/form/ItemPaintableFactory as ItemPaintableFactoryModule
export ItemPaintableFactoryModule
import org/allbinary/graphics/form/ScrollCurrentSelectionForm as ScrollCurrentSelectionFormModule
export ScrollCurrentSelectionFormModule

type
    PreGameScrollSelectionForm* = ref object of ScrollCurrentSelectionForm

proc newPreGameScrollSelectionForm*(title: string, items: JArray[ABCustomItem], formPaintableFactory: ItemPaintableFactory, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): PreGameScrollSelectionForm
proc initPreGameScrollSelectionForm*(this: PreGameScrollSelectionForm, title: string, items: JArray[ABCustomItem], formPaintableFactory: ItemPaintableFactory, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor)
method init*(this: PreGameScrollSelectionForm, rectangle: Rectangle) {.base.}

import org/allbinary/graphics/form/FormTypeFactory as FormTypeFactoryModule
export FormTypeFactoryModule


proc initPreGameScrollSelectionForm*(this: PreGameScrollSelectionForm, title: string, items: JArray[ABCustomItem], formPaintableFactory: ItemPaintableFactory, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor) =
        initScrollCurrentSelectionForm(this, title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor)

proc newPreGameScrollSelectionForm*(title: string, items: JArray[ABCustomItem], formPaintableFactory: ItemPaintableFactory, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): PreGameScrollSelectionForm =
    result = jnewNamed(PreGameScrollSelectionForm(), "org.allbinary.game.displayable.canvas.PreGameScrollSelectionForm")
    initPreGameScrollSelectionForm(result, title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor)

method init*(this: PreGameScrollSelectionForm, rectangle: Rectangle) {.base.} =
        jSuperStatement(procCall(ScrollCurrentSelectionForm(this).init(rectangle, FormTypeFactory.getInstance().TEMP_HORIZONTAL_FORM)))

when declared(newPreGameScrollSelectionFormHook5):
    newPreGameScrollSelectionFormHook5 = proc (title: string, items: JArray[ABCustomItem], formPaintableFactory: ItemPaintableFactory, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): ScrollCurrentSelectionForm = newPreGameScrollSelectionForm(title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor)

