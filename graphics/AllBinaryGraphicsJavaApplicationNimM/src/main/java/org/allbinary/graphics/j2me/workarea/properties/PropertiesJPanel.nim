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
# package org.allbinary.graphics.j2me.workarea.properties

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/Font as FontModule
export FontModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule

type
    PropertiesJPanel* = ref object of JPanel
        rotateJButton*: JButton
        copyVerticalJButton*: JButton
        leftJButton*: JButton
        rotateJPanel*: JPanel
        angleJTextField*: JTextField
        workAreaPropertiesJPanel*: JPanel
        modifierJPanel*: JPanel
        upJButton*: JButton
        jPanel8*: JPanel
        downJButton*: JButton
        jPanel7*: JPanel
        rightJButton*: JButton
        copyHorizontalJButton*: JButton

proc newPropertiesJPanel*(): PropertiesJPanel
proc initPropertiesJPanel*(this: PropertiesJPanel)
method set*(this: PropertiesJPanel, panel: JPanel)
method initComponents*(this: PropertiesJPanel)



# Java field initializers run after the base initializer
proc initFieldsPropertiesJPanel(this: PropertiesJPanel) =
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initPropertiesJPanel*(this: PropertiesJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsPropertiesJPanel()
        this.initComponents()

proc newPropertiesJPanel*(): PropertiesJPanel =
    result = jnewNamed(PropertiesJPanel(), "org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel")
    initPropertiesJPanel(result)

method set*(this: PropertiesJPanel, panel: JPanel) =
        this.workAreaPropertiesJPanel.add(panel)
        this.repaint()

method initComponents*(this: PropertiesJPanel) =
        this.workAreaPropertiesJPanel = newJPanel()
        this.modifierJPanel = newJPanel()
        this.copyVerticalJButton = newJButton()
        this.copyHorizontalJButton = newJButton()
        this.rotateJPanel = newJPanel()
        this.rotateJButton = newJButton()
        this.angleJTextField = newJTextField()
        this.jPanel7 = newJPanel()
        this.upJButton = newJButton()
        this.downJButton = newJButton()
        this.jPanel8 = newJPanel()
        this.leftJButton = newJButton()
        this.rightJButton = newJButton()
        this.setLayout(newGridLayout(2, 1))
        this.workAreaPropertiesJPanel.setLayout(newGridLayout())
        this.add(this.workAreaPropertiesJPanel)
        this.modifierJPanel.setLayout(newGridLayout(6, 0))
        this.copyVerticalJButton.setFont(newFont("Dialog", 0, 10))
        this.copyVerticalJButton.setText("Copy Vertical")
        this.modifierJPanel.add(this.copyVerticalJButton)
        this.copyHorizontalJButton.setFont(newFont("Dialog", 0, 10))
        this.copyHorizontalJButton.setText("Copy Horizontal")
        this.modifierJPanel.add(this.copyHorizontalJButton)
        this.rotateJPanel.setLayout(newGridLayout(1, 2))
        this.rotateJButton.setFont(newFont("Dialog", 0, 10))
        this.rotateJButton.setText("Rotate")
        this.rotateJPanel.add(this.rotateJButton)
        this.angleJTextField.setText("Angle")
        this.rotateJPanel.add(this.angleJTextField)
        this.modifierJPanel.add(this.rotateJPanel)
        this.jPanel7.setLayout(newGridLayout(1, 2))
        this.upJButton.setFont(newFont("Dialog", 0, 10))
        this.upJButton.setText("Up")
        this.jPanel7.add(this.upJButton)
        this.downJButton.setFont(newFont("Dialog", 0, 10))
        this.downJButton.setText("Down")
        this.jPanel7.add(this.downJButton)
        this.modifierJPanel.add(this.jPanel7)
        this.jPanel8.setLayout(newGridLayout(1, 2))
        this.leftJButton.setFont(newFont("Dialog", 0, 10))
        this.leftJButton.setText("Left")
        this.jPanel8.add(this.leftJButton)
        this.rightJButton.setFont(newFont("Dialog", 0, 10))
        this.rightJButton.setText("Right")
        this.jPanel8.add(this.rightJButton)
        this.modifierJPanel.add(this.jPanel8)
        this.add(this.modifierJPanel)

when declared(newPropertiesJPanelHook0):
    newPropertiesJPanelHook0 = proc (): JPanel = newPropertiesJPanel()

