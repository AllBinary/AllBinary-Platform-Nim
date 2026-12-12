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
# package org.allbinary.graphics.j2me.workarea.tools

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MouseStrings* = ref object of JObject
        MOUSE_PRESSED*: string
        MOUSE_RELEASED*: string
        MOUSE_CLICKED*: string
        MOUSE_DRAGGED*: string
        MOUSE_MOVED*: string
        MOUSE_PRESSED_LABEL*: string
        MOUSE_RELEASED_LABEL*: string
        MOUSE_CLICKED_LABEL*: string
        MOUSE_DRAGGED_LABEL*: string
        MOUSE_MOVED_LABEL*: string

proc newMouseStrings*(): MouseStrings
proc getInstance*(t: typedesc[MouseStrings]): MouseStrings {.discardable.}

import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule

var MouseStrings_instanceValue: MouseStrings
var MouseStrings_instanceSet = false
var MouseStrings_instanceFailed = false
proc instance*(t: typedesc[MouseStrings]): MouseStrings =
    if not MouseStrings_instanceSet:
        MouseStrings_instanceSet = true
        try:
            MouseStrings_instanceValue = newMouseStrings()
        except JException:
            MouseStrings_instanceFailed = true
            raise
    elif MouseStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MouseStrings")
    MouseStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsMouseStrings(this: MouseStrings) =
    this.MOUSE_PRESSED = "mousePressed"
    this.MOUSE_RELEASED = "mouseReleased"
    this.MOUSE_CLICKED = "mouseClicked"
    this.MOUSE_DRAGGED = "mouseDragged"
    this.MOUSE_MOVED = "mouseMoved"
    this.MOUSE_PRESSED_LABEL = jstr("MousePressed") & jstr(CommonSeps.getInstance().COLON_SEP)
    this.MOUSE_RELEASED_LABEL = jstr("MouseReleased") & jstr(CommonSeps.getInstance().COLON_SEP)
    this.MOUSE_CLICKED_LABEL = jstr("MouseClicked") & jstr(CommonSeps.getInstance().COLON_SEP)
    this.MOUSE_DRAGGED_LABEL = jstr("MouseDragged") & jstr(CommonSeps.getInstance().COLON_SEP)
    this.MOUSE_MOVED_LABEL = jstr("MouseMoved") & jstr(CommonSeps.getInstance().COLON_SEP)
    discard

proc initMouseStrings*(this: MouseStrings) =
    this.initFieldsMouseStrings()

proc newMouseStrings*(): MouseStrings =
    result = jnewNamed(MouseStrings(), "org.allbinary.graphics.j2me.workarea.tools.MouseStrings")
    initMouseStrings(result)

proc getInstance*(t: typedesc[MouseStrings]): MouseStrings {.discardable.} =
        return MouseStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckMouseStrings() {.used.} =
        discard MouseStrings.getInstance()
        discard MouseStrings.instance


when defined(jClinits):
    proc jclinitMouseStrings*() =
        discard MouseStrings.instance


