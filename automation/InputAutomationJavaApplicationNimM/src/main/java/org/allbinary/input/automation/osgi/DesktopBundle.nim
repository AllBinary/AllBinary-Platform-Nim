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
# package org.allbinary.input.automation.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/Bundle as BundleModule
export BundleModule

type
    DesktopBundle* = ref object of JObject
        bundle*: Bundle

proc newDesktopBundle*(): DesktopBundle
proc initDesktopBundle*(this: DesktopBundle)
method start*(this: DesktopBundle) {.base.}

var DesktopBundle_DESKTOP_SYMBOLIC_NAMEValue: string
var DesktopBundle_DESKTOP_SYMBOLIC_NAMESet = false
var DesktopBundle_DESKTOP_SYMBOLIC_NAMEFailed = false
proc DESKTOP_SYMBOLIC_NAMEPrivate*(t: typedesc[DesktopBundle]): string =
    if not DesktopBundle_DESKTOP_SYMBOLIC_NAMESet:
        DesktopBundle_DESKTOP_SYMBOLIC_NAMESet = true
        try:
            DesktopBundle_DESKTOP_SYMBOLIC_NAMEValue = "org.knopflerfish.bundle.desktop"
        except JException:
            DesktopBundle_DESKTOP_SYMBOLIC_NAMEFailed = true
            raise
    elif DesktopBundle_DESKTOP_SYMBOLIC_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DesktopBundle")
    DesktopBundle_DESKTOP_SYMBOLIC_NAMEValue

import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import bundle/input/automation/InputAutomationBundleActivator as InputAutomationBundleActivatorModule
export InputAutomationBundleActivatorModule
import org/allbinary/gui/dialog/BasicTextJDialog as BasicTextJDialogModule
export BasicTextJDialogModule
import org/allbinary/input/automation/osgi/JDialog as JDialogModule
export JDialogModule


# Java field initializers run after the base initializer
proc initFieldsDesktopBundle(this: DesktopBundle) =
    
    discard

proc initDesktopBundle*(this: DesktopBundle) =
        this.initFieldsDesktopBundle()
        var bundleContext: BundleContext = InputAutomationBundleActivator.getBundleContext()
        if (not jIsNil(bundleContext)):
            var bundleArray: JArray[Bundle] = bundleContext.getBundles()
            block:
                var index: int32 = 0
                while index < bundleArray.length:
                    defer: index = index +% 1
                    var bundle: Bundle = bundleArray[index]
                    var symbolicName: string = bundle.getSymbolicName()
                    if jCompareTo(symbolicName, DesktopBundle.DESKTOP_SYMBOLIC_NAMEPrivate) == 0:
                        this.bundle = bundle
        else:
            var textJDialog: JDialog = newBasicTextJDialog("BundlContext is Null")
            textJDialog.setVisible(true)

proc newDesktopBundle*(): DesktopBundle =
    result = jnewNamed(DesktopBundle(), "org.allbinary.input.automation.osgi.DesktopBundle")
    initDesktopBundle(result)

method start*(this: DesktopBundle) {.base.} =
        this.bundle.start()

