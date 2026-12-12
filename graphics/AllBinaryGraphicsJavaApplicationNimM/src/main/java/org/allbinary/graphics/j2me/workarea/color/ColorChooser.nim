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
# package org.allbinary.graphics.j2me.workarea.color

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/BorderLayout as BorderLayoutModule
export BorderLayoutModule

type
    ColorChooser* = ref object of JPanel
        jColorChooser1*: JColorChooser

proc newColorChooser*(): ColorChooser
proc initColorChooser*(this: ColorChooser)
method initComponents*(this: ColorChooser)



# Java field initializers run after the base initializer
proc initFieldsColorChooser(this: ColorChooser) =
    
    discard

proc initColorChooser*(this: ColorChooser) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsColorChooser()
        this.initComponents()

proc newColorChooser*(): ColorChooser =
    result = jnewNamed(ColorChooser(), "org.allbinary.graphics.j2me.workarea.color.ColorChooser")
    initColorChooser(result)

method initComponents*(this: ColorChooser) =
        this.jColorChooser1 = newJColorChooser()
        this.setLayout(newBorderLayout())
        this.add(this.jColorChooser1, BorderLayout.CENTER)

when declared(newColorChooserHook0):
    newColorChooserHook0 = proc (): JPanel = newColorChooser()

