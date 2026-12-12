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
# package org.allbinary.graphics.j2me.workarea

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel as WorkAreaJTreeJPanelModule
export WorkAreaJTreeJPanelModule

type
    WorkAreaJTreeJPanel_Anon_initComponents_5* = ref object of MouseAdapter
        jouter*: WorkAreaJTreeJPanel

proc newWorkAreaJTreeJPanel_Anon_initComponents_5*(jouter: WorkAreaJTreeJPanel): WorkAreaJTreeJPanel_Anon_initComponents_5
proc initWorkAreaJTreeJPanel_Anon_initComponents_5*(this: WorkAreaJTreeJPanel_Anon_initComponents_5, jouter: WorkAreaJTreeJPanel)
method mousePressed*(this: WorkAreaJTreeJPanel_Anon_initComponents_5, evt: MouseEvent)

import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel as WorkAreaJTreeJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsWorkAreaJTreeJPanel_Anon_initComponents_5(this: WorkAreaJTreeJPanel_Anon_initComponents_5) =
    
    discard

proc initWorkAreaJTreeJPanel_Anon_initComponents_5*(this: WorkAreaJTreeJPanel_Anon_initComponents_5, jouter: WorkAreaJTreeJPanel) =
        when declared(initMouseAdapter): initMouseAdapter(this)
        this.initFieldsWorkAreaJTreeJPanel_Anon_initComponents_5()
        this.jouter = jouter

proc newWorkAreaJTreeJPanel_Anon_initComponents_5*(jouter: WorkAreaJTreeJPanel): WorkAreaJTreeJPanel_Anon_initComponents_5 =
    result = jnewNamed(WorkAreaJTreeJPanel_Anon_initComponents_5(), "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_Anon_initComponents_5")
    initWorkAreaJTreeJPanel_Anon_initComponents_5(result, jouter)

method mousePressed*(this: WorkAreaJTreeJPanel_Anon_initComponents_5, evt: MouseEvent) =
        this.jouter.workAreaPropertiesJPanelMousePressed(evt)

when declared(newWorkAreaJTreeJPanel_Anon_initComponents_5Hook1):
    newWorkAreaJTreeJPanel_Anon_initComponents_5Hook1 = proc (jouter: WorkAreaJTreeJPanel): MouseAdapter = newWorkAreaJTreeJPanel_Anon_initComponents_5(jouter)

