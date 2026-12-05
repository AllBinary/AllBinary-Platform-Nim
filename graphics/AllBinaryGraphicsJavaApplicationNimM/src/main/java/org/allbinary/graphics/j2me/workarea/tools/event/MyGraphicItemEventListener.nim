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
# package org.allbinary.graphics.j2me.workarea.tools.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEvent as MyGraphicItemEventModule
export MyGraphicItemEventModule

type
    MyGraphicItemEventListener* = ref object of JObject

proc newMyGraphicItemEventListener*(): MyGraphicItemEventListener = MyGraphicItemEventListener()



method delete*(this: MyGraphicItemEventListener, evt: MyGraphicItemEvent) {.base.} =
        raise newJException("AbstractMethodError", "delete")

method duplicate*(this: MyGraphicItemEventListener, evt: MyGraphicItemEvent) {.base.} =
        raise newJException("AbstractMethodError", "duplicate")

method rotate*(this: MyGraphicItemEventListener, evt: MyGraphicItemEvent) {.base.} =
        raise newJException("AbstractMethodError", "rotate")

method highlight*(this: MyGraphicItemEventListener, evt: MyGraphicItemEvent) {.base.} =
        raise newJException("AbstractMethodError", "highlight")

method deselect*(this: MyGraphicItemEventListener, evt: MyGraphicItemEvent) {.base.} =
        raise newJException("AbstractMethodError", "deselect")

