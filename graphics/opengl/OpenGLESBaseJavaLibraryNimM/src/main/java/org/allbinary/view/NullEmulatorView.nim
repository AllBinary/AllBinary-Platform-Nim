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
# package org.allbinary.view

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Displayable as DisplayableModule
export DisplayableModule
import javax/microedition/midlet/MIDlet as MIDletModule
export MIDletModule
import org/allbinary/view/EmulatorViewInterface as EmulatorViewInterfaceModule
export EmulatorViewInterfaceModule

type
    NullEmulatorView* = ref object of EmulatorViewInterface

proc newNullEmulatorView*(): NullEmulatorView
method setMidlet*(this: NullEmulatorView, midlet: MIDlet)
method onEmulatorInitComplete*(this: NullEmulatorView, midletActivity: JObject)
method onSetDisplayable*(this: NullEmulatorView, displayable: Displayable)


var NullEmulatorView_NULL_EMULATOR_VIEWStaticValue: NullEmulatorView
var NullEmulatorView_NULL_EMULATOR_VIEWStaticSet = false
var NullEmulatorView_NULL_EMULATOR_VIEWStaticFailed = false
proc NULL_EMULATOR_VIEWStatic*(t: typedesc[NullEmulatorView]): NullEmulatorView =
    if not NullEmulatorView_NULL_EMULATOR_VIEWStaticSet:
        NullEmulatorView_NULL_EMULATOR_VIEWStaticSet = true
        try:
            NullEmulatorView_NULL_EMULATOR_VIEWStaticValue = newNullEmulatorView()
        except JException:
            NullEmulatorView_NULL_EMULATOR_VIEWStaticFailed = true
            raise
    elif NullEmulatorView_NULL_EMULATOR_VIEWStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullEmulatorView")
    NullEmulatorView_NULL_EMULATOR_VIEWStaticValue


proc initNullEmulatorView*(this: NullEmulatorView) =
    discard

proc newNullEmulatorView*(): NullEmulatorView =
    result = jnewNamed(NullEmulatorView(), "org.allbinary.view.NullEmulatorView")
    initNullEmulatorView(result)

method setMidlet*(this: NullEmulatorView, midlet: MIDlet) =
        discard

method onEmulatorInitComplete*(this: NullEmulatorView, midletActivity: JObject) =
        discard

method onSetDisplayable*(this: NullEmulatorView, displayable: Displayable) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullEmulatorView() {.used.} =
        discard NullEmulatorView.NULL_EMULATOR_VIEWStatic


when defined(jClinits):
    proc jclinitNullEmulatorView*() =
        discard NullEmulatorView.NULL_EMULATOR_VIEWStatic


