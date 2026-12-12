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
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel as WorkAreaJTreeJPanelModule
export WorkAreaJTreeJPanelModule

type
    WorkAreaJTreeJPanel_Anon_initComponents_1* = ref object of PopupMenuListener
        jouter*: WorkAreaJTreeJPanel

proc newWorkAreaJTreeJPanel_Anon_initComponents_1*(jouter: WorkAreaJTreeJPanel): WorkAreaJTreeJPanel_Anon_initComponents_1
proc initWorkAreaJTreeJPanel_Anon_initComponents_1*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, jouter: WorkAreaJTreeJPanel)
method popupMenuCanceled*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, evt: PopupMenuEvent)
method popupMenuWillBecomeInvisible*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, evt: PopupMenuEvent)
method popupMenuWillBecomeVisible*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, evt: PopupMenuEvent)

import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel as WorkAreaJTreeJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsWorkAreaJTreeJPanel_Anon_initComponents_1(this: WorkAreaJTreeJPanel_Anon_initComponents_1) =
    
    discard

proc initWorkAreaJTreeJPanel_Anon_initComponents_1*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, jouter: WorkAreaJTreeJPanel) =
        this.initFieldsWorkAreaJTreeJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newWorkAreaJTreeJPanel_Anon_initComponents_1*(jouter: WorkAreaJTreeJPanel): WorkAreaJTreeJPanel_Anon_initComponents_1 =
    result = jnewNamed(WorkAreaJTreeJPanel_Anon_initComponents_1(), "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel_Anon_initComponents_1")
    initWorkAreaJTreeJPanel_Anon_initComponents_1(result, jouter)

method popupMenuCanceled*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, evt: PopupMenuEvent) =
        discard

method popupMenuWillBecomeInvisible*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, evt: PopupMenuEvent) =
        this.jouter.itemJPopupMenuPopupMenuWillBecomeInvisible(evt)

method popupMenuWillBecomeVisible*(this: WorkAreaJTreeJPanel_Anon_initComponents_1, evt: PopupMenuEvent) =
        this.jouter.itemJPopupMenuPopupMenuWillBecomeVisible(evt)

