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
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/beans/PropertyChangeEvent as PropertyChangeEventModule
export PropertyChangeEventModule
import java/beans/PropertyChangeListener as PropertyChangeListenerModule
export PropertyChangeListenerModule
import org/allbinary/image/gui/ImageUnifierJPanel as ImageUnifierJPanelModule
export ImageUnifierJPanelModule

type
    ImageUnifierJPanel_Anon_initComponents_6* = ref object of PropertyChangeListener
        jouter*: ImageUnifierJPanel

proc newImageUnifierJPanel_Anon_initComponents_6*(jouter: ImageUnifierJPanel): ImageUnifierJPanel_Anon_initComponents_6
proc initImageUnifierJPanel_Anon_initComponents_6*(this: ImageUnifierJPanel_Anon_initComponents_6, jouter: ImageUnifierJPanel)
method propertyChange*(this: ImageUnifierJPanel_Anon_initComponents_6, evt: PropertyChangeEvent)

import org/allbinary/image/gui/ImageUnifierJPanel as ImageUnifierJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsImageUnifierJPanel_Anon_initComponents_6(this: ImageUnifierJPanel_Anon_initComponents_6) =
    
    discard

proc initImageUnifierJPanel_Anon_initComponents_6*(this: ImageUnifierJPanel_Anon_initComponents_6, jouter: ImageUnifierJPanel) =
        this.initFieldsImageUnifierJPanel_Anon_initComponents_6()
        this.jouter = jouter

proc newImageUnifierJPanel_Anon_initComponents_6*(jouter: ImageUnifierJPanel): ImageUnifierJPanel_Anon_initComponents_6 =
    result = jnewNamed(ImageUnifierJPanel_Anon_initComponents_6(), "org.allbinary.image.gui.ImageUnifierJPanel_Anon_initComponents_6")
    initImageUnifierJPanel_Anon_initComponents_6(result, jouter)

method propertyChange*(this: ImageUnifierJPanel_Anon_initComponents_6, evt: PropertyChangeEvent) =
        this.jouter.columnsJTextFieldPropertyChange(evt)

