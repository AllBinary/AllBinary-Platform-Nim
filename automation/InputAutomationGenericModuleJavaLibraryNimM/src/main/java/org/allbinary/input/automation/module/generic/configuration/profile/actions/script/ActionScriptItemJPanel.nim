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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Short as ShortModule
export ShortModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule

type
    ActionScriptItemJPanel* = ref object of JPanel
        childActionScriptConditionJPanel*: JPanel
        newActionScriptConditionJPanel*: JPanel
        newActionScriptInputJPanel*: JPanel
        removeJPanel*: JPanel
        scriptItemJPanel*: JPanel

proc newActionScriptItemJPanel*(): ActionScriptItemJPanel
proc initActionScriptItemJPanel*(this: ActionScriptItemJPanel)
method getNewActionScriptInputJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.}
method setNewActionScriptInputJPanel*(this: ActionScriptItemJPanel, newActionScriptInputJPanel: JPanel)
method getRemoveJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.}
method setRemoveJPanel*(this: ActionScriptItemJPanel, removeJPanel: JPanel)
method getScriptItemJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.}
method setScriptItemJPanel*(this: ActionScriptItemJPanel, scriptItemJPanel: JPanel)
method getNewActionScriptConditionJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.}
method setNewActionScriptConditionJPanel*(this: ActionScriptItemJPanel, newActionScriptConditionJPanel: JPanel)
method getChildActionScriptConditionJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.}
method setChildActionScriptConditionJPanel*(this: ActionScriptItemJPanel, childActionScriptConditionJPanel: JPanel)
method initComponents*(this: ActionScriptItemJPanel)



# Java field initializers run after the base initializer
proc initFieldsActionScriptItemJPanel(this: ActionScriptItemJPanel) =
    
    
    
    
    
    discard

proc initActionScriptItemJPanel*(this: ActionScriptItemJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsActionScriptItemJPanel()
        this.initComponents()

proc newActionScriptItemJPanel*(): ActionScriptItemJPanel =
    result = jnewNamed(ActionScriptItemJPanel(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel")
    initActionScriptItemJPanel(result)

method getNewActionScriptInputJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.} =
        return this.newActionScriptInputJPanel

method setNewActionScriptInputJPanel*(this: ActionScriptItemJPanel, newActionScriptInputJPanel: JPanel) =
        this.newActionScriptInputJPanel = newActionScriptInputJPanel

method getRemoveJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.} =
        return this.removeJPanel

method setRemoveJPanel*(this: ActionScriptItemJPanel, removeJPanel: JPanel) =
        this.removeJPanel = removeJPanel

method getScriptItemJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.} =
        return this.scriptItemJPanel

method setScriptItemJPanel*(this: ActionScriptItemJPanel, scriptItemJPanel: JPanel) =
        this.scriptItemJPanel = scriptItemJPanel

method getNewActionScriptConditionJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.} =
        return this.newActionScriptConditionJPanel

method setNewActionScriptConditionJPanel*(this: ActionScriptItemJPanel, newActionScriptConditionJPanel: JPanel) =
        this.newActionScriptConditionJPanel = newActionScriptConditionJPanel

method getChildActionScriptConditionJPanel*(this: ActionScriptItemJPanel): JPanel {.discardable.} =
        return this.childActionScriptConditionJPanel

method setChildActionScriptConditionJPanel*(this: ActionScriptItemJPanel, childActionScriptConditionJPanel: JPanel) =
        this.childActionScriptConditionJPanel = childActionScriptConditionJPanel

method initComponents*(this: ActionScriptItemJPanel) =
        this.newActionScriptInputJPanel = newJPanel()
        this.childActionScriptConditionJPanel = newJPanel()
        this.newActionScriptConditionJPanel = newJPanel()
        this.scriptItemJPanel = newJPanel()
        this.removeJPanel = newJPanel()
        this.newActionScriptInputJPanel.setLayout(newGridLayout(1, 0))
        var childActionScriptConditionJPanelLayout: GroupLayout = newGroupLayout(this.childActionScriptConditionJPanel)
        this.childActionScriptConditionJPanel.setLayout(childActionScriptConditionJPanelLayout)
        childActionScriptConditionJPanelLayout.setHorizontalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 229, Short.MAX_VALUE))
        childActionScriptConditionJPanelLayout.setVerticalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 8, Short.MAX_VALUE))
        this.newActionScriptConditionJPanel.setLayout(newGridLayout(1, 0))
        this.scriptItemJPanel.setLayout(newGridLayout(1, 1))
        this.removeJPanel.setLayout(newGridLayout(1, 1))
        this.removeJPanel.setMinimumSize(newDimension(30, 20))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.scriptItemJPanel, GroupLayout.PREFERRED_SIZE, 167, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.removeJPanel, GroupLayout.DEFAULT_SIZE, 56, Short.MAX_VALUE)).addComponent(this.newActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent(this.newActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent(this.childActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.scriptItemJPanel, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE).addComponent(this.removeJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.childActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, 28, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 30, GroupLayout.PREFERRED_SIZE)))

when declared(newActionScriptItemJPanelHook0):
    newActionScriptItemJPanelHook0 = proc (): JPanel = newActionScriptItemJPanel()

