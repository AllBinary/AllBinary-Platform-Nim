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
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/input/automation/actions/script/JTreeInterface as JTreeInterfaceModule
export JTreeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScriptJPanel_Anon_initComponents_1 as GenericProfileActionScriptJPanel_Anon_initComponents_1Module
export GenericProfileActionScriptJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScript as GenericProfileActionScriptModule
export GenericProfileActionScriptModule

type
    GenericProfileActionScriptJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        defaultMutableTreeNode*: DefaultMutableTreeNode
        genericProfileActionScript*: GenericProfileActionScript
        actionScriptJTree*: JTree
        jScrollPane1*: JScrollPane

converter jAsJTreeInterface*(value: GenericProfileActionScriptJPanel): JTreeInterface = cast[JTreeInterface](value)
proc newGenericProfileActionScriptJPanel*(): GenericProfileActionScriptJPanel
proc initGenericProfileActionScriptJPanel*(this: GenericProfileActionScriptJPanel)
method updateJTree*(this: GenericProfileActionScriptJPanel)
method getGenericProfileActionScript*(this: GenericProfileActionScriptJPanel): GenericProfileActionScript {.discardable.}
method setGenericProfileActionScript*(this: GenericProfileActionScriptJPanel, genericProfileActionScript: GenericProfileActionScript)
method getActionScriptJTree*(this: GenericProfileActionScriptJPanel): JTree {.discardable.}
method setActionScriptJTree*(this: GenericProfileActionScriptJPanel, actionScriptJTree: JTree)
method initComponents*(this: GenericProfileActionScriptJPanel)
method actionScriptJTreeMouseReleased*(this: GenericProfileActionScriptJPanel, evt: MouseEvent)
method actionScriptJTreeMouseClicked*(this: GenericProfileActionScriptJPanel, evt: MouseEvent)

import org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface as CustomTreeNodeInterfaceModule
export CustomTreeNodeInterfaceModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/JPopupMenu as JPopupMenuModule
export JPopupMenuModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/JComponent as JComponentModule
export JComponentModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionScriptJPanel(this: GenericProfileActionScriptJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.defaultMutableTreeNode = newDefaultMutableTreeNode("Root")
    
    
    
    discard

proc initGenericProfileActionScriptJPanel*(this: GenericProfileActionScriptJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsGenericProfileActionScriptJPanel()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()

proc newGenericProfileActionScriptJPanel*(): GenericProfileActionScriptJPanel =
    result = jnewNamed(GenericProfileActionScriptJPanel(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel")
    initGenericProfileActionScriptJPanel(result)

method updateJTree*(this: GenericProfileActionScriptJPanel) =
        var defaultTreeModel: DefaultTreeModel = newDefaultTreeModel(this.getGenericProfileActionScript())
        this.getActionScriptJTree().setModel(defaultTreeModel)
        this.repaint()
        this.logUtil.putF("Updated UI", this, "updateJTree")

method getGenericProfileActionScript*(this: GenericProfileActionScriptJPanel): GenericProfileActionScript {.discardable.} =
        return this.genericProfileActionScript

method setGenericProfileActionScript*(this: GenericProfileActionScriptJPanel, genericProfileActionScript: GenericProfileActionScript) =
        this.genericProfileActionScript = genericProfileActionScript

method getActionScriptJTree*(this: GenericProfileActionScriptJPanel): JTree {.discardable.} =
        return this.actionScriptJTree

method setActionScriptJTree*(this: GenericProfileActionScriptJPanel, actionScriptJTree: JTree) =
        this.actionScriptJTree = actionScriptJTree

method initComponents*(this: GenericProfileActionScriptJPanel) =
        this.jScrollPane1 = newJScrollPane()
        this.actionScriptJTree = newJTree()
        this.setLayout(newGridLayout(1, 0))
        this.actionScriptJTree.setPreferredSize(newDimension(500, 500))
        this.actionScriptJTree.addMouseListener(newGenericProfileActionScriptJPanel_Anon_initComponents_1(this))
        this.jScrollPane1.setViewportView(this.actionScriptJTree)
        this.add(this.jScrollPane1)

method actionScriptJTreeMouseReleased*(this: GenericProfileActionScriptJPanel, evt: MouseEvent) =
        var button: int32 = evt.getButton()
        if button == MouseEvent.BUTTON3:
            var treePath: TreePath = this.getActionScriptJTree().getSelectionPath()
            if (not jIsNil(treePath)):
                var anyType: JObject = treePath.getLastPathComponent()
                if (anyType of CustomTreeNodeInterface):
                    var customTreeNodeInterface: CustomTreeNodeInterface = CustomTreeNodeInterface(JObject(anyType))
                    var jPopupMenu: JPopupMenu = customTreeNodeInterface.getJPopupMenu()
                    jPopupMenu.show(JComponent(JObject(evt.getSource())), evt.getX(), evt.getY())

method actionScriptJTreeMouseClicked*(this: GenericProfileActionScriptJPanel, evt: MouseEvent) =
        discard

when declared(newGenericProfileActionScriptJPanelHook0):
    newGenericProfileActionScriptJPanelHook0 = proc (): JPanel = newGenericProfileActionScriptJPanel()

