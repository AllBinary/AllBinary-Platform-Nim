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
# package org.allbinary.input.automation.module.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Short as ShortModule
export ShortModule

type
    BlankModuleConfigurationJPanel* = ref object of JPanel
        jLabel1*: JLabel

proc newBlankModuleConfigurationJPanel*(): BlankModuleConfigurationJPanel
proc initBlankModuleConfigurationJPanel*(this: BlankModuleConfigurationJPanel)
method initComponents*(this: BlankModuleConfigurationJPanel)



# Java field initializers run after the base initializer
proc initFieldsBlankModuleConfigurationJPanel(this: BlankModuleConfigurationJPanel) =
    
    discard

proc initBlankModuleConfigurationJPanel*(this: BlankModuleConfigurationJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsBlankModuleConfigurationJPanel()
        this.initComponents()

proc newBlankModuleConfigurationJPanel*(): BlankModuleConfigurationJPanel =
    result = jnewNamed(BlankModuleConfigurationJPanel(), "org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel")
    initBlankModuleConfigurationJPanel(result)

method initComponents*(this: BlankModuleConfigurationJPanel) =
        this.jLabel1 = newJLabel()
        this.jLabel1.setText("No Configuration Available")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup().addContainerGap(231, Short.MAX_VALUE).addComponent(this.jLabel1).addGap(225, 225, 225)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel1).addContainerGap(362, Short.MAX_VALUE)))

when declared(newBlankModuleConfigurationJPanelHook0):
    newBlankModuleConfigurationJPanelHook0 = proc (): JPanel = newBlankModuleConfigurationJPanel()

