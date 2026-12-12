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
import java/awt/event/KeyAdapter as KeyAdapterModule
export KeyAdapterModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanel as WorkAreaJPanelModule
export WorkAreaJPanelModule

type
    WorkAreaJPanel_Anon_initComponents_1* = ref object of KeyAdapter
        jouter*: WorkAreaJPanel

proc newWorkAreaJPanel_Anon_initComponents_1*(jouter: WorkAreaJPanel): WorkAreaJPanel_Anon_initComponents_1
proc initWorkAreaJPanel_Anon_initComponents_1*(this: WorkAreaJPanel_Anon_initComponents_1, jouter: WorkAreaJPanel)
method keyTyped*(this: WorkAreaJPanel_Anon_initComponents_1, evt: KeyEvent)
method keyPressed*(this: WorkAreaJPanel_Anon_initComponents_1, evt: KeyEvent)
method keyReleased*(this: WorkAreaJPanel_Anon_initComponents_1, evt: KeyEvent)

import org/allbinary/graphics/j2me/workarea/WorkAreaJPanel as WorkAreaJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsWorkAreaJPanel_Anon_initComponents_1(this: WorkAreaJPanel_Anon_initComponents_1) =
    
    discard

proc initWorkAreaJPanel_Anon_initComponents_1*(this: WorkAreaJPanel_Anon_initComponents_1, jouter: WorkAreaJPanel) =
        when declared(initKeyAdapter): initKeyAdapter(this)
        this.initFieldsWorkAreaJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newWorkAreaJPanel_Anon_initComponents_1*(jouter: WorkAreaJPanel): WorkAreaJPanel_Anon_initComponents_1 =
    result = jnewNamed(WorkAreaJPanel_Anon_initComponents_1(), "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel_Anon_initComponents_1")
    initWorkAreaJPanel_Anon_initComponents_1(result, jouter)

method keyTyped*(this: WorkAreaJPanel_Anon_initComponents_1, evt: KeyEvent) =
        this.jouter.innerJPanelKeyTyped(evt)

method keyPressed*(this: WorkAreaJPanel_Anon_initComponents_1, evt: KeyEvent) =
        this.jouter.innerJPanelKeyPressed(evt)

method keyReleased*(this: WorkAreaJPanel_Anon_initComponents_1, evt: KeyEvent) =
        this.jouter.innerJPanelKeyReleased(evt)

when declared(newWorkAreaJPanel_Anon_initComponents_1Hook1):
    newWorkAreaJPanel_Anon_initComponents_1Hook1 = proc (jouter: WorkAreaJPanel): KeyAdapter = newWorkAreaJPanel_Anon_initComponents_1(jouter)

