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

type
    PopupMenuInterface* = ref object of JObject

proc newPopupMenuInterface*(): PopupMenuInterface = PopupMenuInterface()



method popupMenu*(this: PopupMenuInterface) {.base.} =
        raise newJException("AbstractMethodError", "popupMenu")

method closeMenu*(this: PopupMenuInterface) {.base.} =
        raise newJException("AbstractMethodError", "closeMenu")

method toggleMenu*(this: PopupMenuInterface) {.base.} =
        raise newJException("AbstractMethodError", "toggleMenu")

