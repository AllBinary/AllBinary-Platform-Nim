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
# package org.allbinary.logic.control.contraints.display.browser

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/control/contraints/display/browser/DisplayInBrowserContraintsInterface as DisplayInBrowserContraintsInterfaceModule
export DisplayInBrowserContraintsInterfaceModule

type
    DisplayInBrowserContraints* = ref object of DisplayInBrowserContraintsInterface
        frameable*: bool
        mountable*: bool
        quickFrameable*: bool
        mountedLink*: string

proc newDisplayInBrowserContraints*(node: Node): DisplayInBrowserContraints
proc initDisplayInBrowserContraints*(this: DisplayInBrowserContraints, node: Node)
method isMountable*(this: DisplayInBrowserContraints): bool {.discardable.}
method setMountable*(this: DisplayInBrowserContraints, mountable: bool)
method isFrameable*(this: DisplayInBrowserContraints): bool {.discardable.}
method setFrameable*(this: DisplayInBrowserContraints, frameable: bool)
method isQuickFrameable*(this: DisplayInBrowserContraints): bool {.discardable.}
method setQuickFrameable*(this: DisplayInBrowserContraints, quickFrameable: bool)
method getMountedLink*(this: DisplayInBrowserContraints): string {.discardable.}
method setMountedLink*(this: DisplayInBrowserContraints, mountedLink: string)



# Java field initializers run after the base initializer
proc initFieldsDisplayInBrowserContraints(this: DisplayInBrowserContraints) =
    this.frameable = false
    this.mountable = false
    this.quickFrameable = false
    this.mountedLink = ""
    discard

proc initDisplayInBrowserContraints*(this: DisplayInBrowserContraints, node: Node) =
        this.initFieldsDisplayInBrowserContraints()
        discard

proc newDisplayInBrowserContraints*(node: Node): DisplayInBrowserContraints =
    result = jnewNamed(DisplayInBrowserContraints(), "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints")
    initDisplayInBrowserContraints(result, node)

method isMountable*(this: DisplayInBrowserContraints): bool {.discardable.} =
        return this.mountable

method setMountable*(this: DisplayInBrowserContraints, mountable: bool) =
        this.mountable = mountable

method isFrameable*(this: DisplayInBrowserContraints): bool {.discardable.} =
        return this.frameable

method setFrameable*(this: DisplayInBrowserContraints, frameable: bool) =
        this.frameable = frameable

method isQuickFrameable*(this: DisplayInBrowserContraints): bool {.discardable.} =
        return this.quickFrameable

method setQuickFrameable*(this: DisplayInBrowserContraints, quickFrameable: bool) =
        this.quickFrameable = quickFrameable

method getMountedLink*(this: DisplayInBrowserContraints): string {.discardable.} =
        return this.mountedLink

method setMountedLink*(this: DisplayInBrowserContraints, mountedLink: string) =
        this.mountedLink = mountedLink

