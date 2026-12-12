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
# package org.allbinary.graphics

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ItemColorFactory* = ref object of JObject
        INVERT_PAINT*: int32
        PAINT*: int32
        TEXT_FIELD_NO_FOCUS*: int32

proc newItemColorFactory*(): ItemColorFactory
proc getInstance*(t: typedesc[ItemColorFactory]): ItemColorFactory {.discardable.}


var ItemColorFactory_instanceValue: ItemColorFactory
var ItemColorFactory_instanceSet = false
var ItemColorFactory_instanceFailed = false
proc instance*(t: typedesc[ItemColorFactory]): ItemColorFactory =
    if not ItemColorFactory_instanceSet:
        ItemColorFactory_instanceSet = true
        try:
            ItemColorFactory_instanceValue = newItemColorFactory()
        except JException:
            ItemColorFactory_instanceFailed = true
            raise
    elif ItemColorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ItemColorFactory")
    ItemColorFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsItemColorFactory(this: ItemColorFactory) =
    this.INVERT_PAINT = cast[int32](0xFF000000'u32)
    this.PAINT = cast[int32](0xFFe07718'u32)
    this.TEXT_FIELD_NO_FOCUS = 0x7F7F7F
    discard

proc initItemColorFactory*(this: ItemColorFactory) =
    this.initFieldsItemColorFactory()

proc newItemColorFactory*(): ItemColorFactory =
    result = jnewNamed(ItemColorFactory(), "org.allbinary.graphics.ItemColorFactory")
    initItemColorFactory(result)

proc getInstance*(t: typedesc[ItemColorFactory]): ItemColorFactory {.discardable.} =
        return ItemColorFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckItemColorFactory() {.used.} =
        discard ItemColorFactory.getInstance()
        discard ItemColorFactory.instance


when defined(jClinits):
    proc jclinitItemColorFactory*() =
        discard ItemColorFactory.instance


