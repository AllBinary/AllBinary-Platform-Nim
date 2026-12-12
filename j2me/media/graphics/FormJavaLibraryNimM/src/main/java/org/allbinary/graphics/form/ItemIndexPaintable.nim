#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.form

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule

type
    ItemIndexPaintable* = ref object of JObject

proc newItemIndexPaintable*(): ItemIndexPaintable
proc getInstance*(t: typedesc[ItemIndexPaintable]): ItemIndexPaintable {.discardable.}
method paint*(this: ItemIndexPaintable, graphics: Graphics, index: int32, item: ABCustomItem, dx: int32, dy: int32): int32 {.base, discardable.}


var ItemIndexPaintable_instanceValue: ItemIndexPaintable
var ItemIndexPaintable_instanceSet = false
var ItemIndexPaintable_instanceFailed = false
proc instance*(t: typedesc[ItemIndexPaintable]): ItemIndexPaintable =
    if not ItemIndexPaintable_instanceSet:
        ItemIndexPaintable_instanceSet = true
        try:
            ItemIndexPaintable_instanceValue = newItemIndexPaintable()
        except JException:
            ItemIndexPaintable_instanceFailed = true
            raise
    elif ItemIndexPaintable_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ItemIndexPaintable")
    ItemIndexPaintable_instanceValue


proc initItemIndexPaintable*(this: ItemIndexPaintable) =
    discard

proc newItemIndexPaintable*(): ItemIndexPaintable =
    result = jnewNamed(ItemIndexPaintable(), "org.allbinary.graphics.form.ItemIndexPaintable")
    initItemIndexPaintable(result)

proc getInstance*(t: typedesc[ItemIndexPaintable]): ItemIndexPaintable {.discardable.} =
        return ItemIndexPaintable.instance

method paint*(this: ItemIndexPaintable, graphics: Graphics, index: int32, item: ABCustomItem, dx: int32, dy: int32): int32 {.base, discardable.} =
        return 0

when defined(jStaticCheck):
    proc jStaticCheckItemIndexPaintable() {.used.} =
        discard ItemIndexPaintable.getInstance()
        discard ItemIndexPaintable.instance


when defined(jClinits):
    proc jclinitItemIndexPaintable*() =
        discard ItemIndexPaintable.instance


