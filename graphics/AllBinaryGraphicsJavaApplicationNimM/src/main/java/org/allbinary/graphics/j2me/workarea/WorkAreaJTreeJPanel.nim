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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel_Anon_updateTree_1 as WorkAreaJTreeJPanel_Anon_updateTree_1Module
export WorkAreaJTreeJPanel_Anon_updateTree_1Module
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel_Anon_initComponents_1 as WorkAreaJTreeJPanel_Anon_initComponents_1Module
export WorkAreaJTreeJPanel_Anon_initComponents_1Module
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel_Anon_initComponents_2 as WorkAreaJTreeJPanel_Anon_initComponents_2Module
export WorkAreaJTreeJPanel_Anon_initComponents_2Module
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel_Anon_initComponents_3 as WorkAreaJTreeJPanel_Anon_initComponents_3Module
export WorkAreaJTreeJPanel_Anon_initComponents_3Module
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel_Anon_initComponents_4 as WorkAreaJTreeJPanel_Anon_initComponents_4Module
export WorkAreaJTreeJPanel_Anon_initComponents_4Module
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel_Anon_initComponents_5 as WorkAreaJTreeJPanel_Anon_initComponents_5Module
export WorkAreaJTreeJPanel_Anon_initComponents_5Module
import org/allbinary/graphics/j2me/workarea/JTree as JTreeModule
export JTreeModule

type
    WorkAreaJTreeJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        rootTreeNode*: DefaultMutableTreeNode
        workAreaJTree*: JTree
        highlightedBasicArrayList*: BasicArrayList
        copyJMenuItem*: JMenuItem
        deleteJMenuItem*: JMenuItem
        itemJPopupMenu*: JPopupMenu
        itemJScrollPane1*: JScrollPane
        rotateJMenuItem*: JMenuItem
        workAreaPropertiesJPanel*: JPanel

proc newWorkAreaJTreeJPanel*(workAreaName: string): WorkAreaJTreeJPanel
proc initWorkAreaJTreeJPanel*(this: WorkAreaJTreeJPanel, workAreaName: string)
method add*(this: WorkAreaJTreeJPanel, treeNode: MutableTreeNode)
method updateTree*(this: WorkAreaJTreeJPanel)
method getNode*(this: WorkAreaJTreeJPanel, treePathArray: JArray[TreePath]): BasicArrayList {.discardable.}
method getNode*(this: WorkAreaJTreeJPanel, treePath: TreePath): DefaultMutableTreeNode {.discardable.}
method deselectAll*(this: WorkAreaJTreeJPanel)
method selectGraphicItem*(this: WorkAreaJTreeJPanel, node: DefaultMutableTreeNode)
method removeGraphicItem*(this: WorkAreaJTreeJPanel, node: DefaultMutableTreeNode)
method removeCanvas*(this: WorkAreaJTreeJPanel, node: DefaultMutableTreeNode)
method remove*(this: WorkAreaJTreeJPanel, treePath: TreePath)
method copy*(this: WorkAreaJTreeJPanel)
method copy*(this: WorkAreaJTreeJPanel, treePath: TreePath)
method rotate*(this: WorkAreaJTreeJPanel, treePath: TreePath, angle: float64)
method getRootTreeNode*(this: WorkAreaJTreeJPanel): MutableTreeNode {.discardable.}
method expand*(this: WorkAreaJTreeJPanel)
method expand*(this: WorkAreaJTreeJPanel, treePath: TreePath)
method initComponents*(this: WorkAreaJTreeJPanel)
method rotateJMenuItemMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent)
method workAreaJTreeMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent)
method itemJPopupMenuPopupMenuWillBecomeInvisible*(this: WorkAreaJTreeJPanel, evt: PopupMenuEvent)
method itemJPopupMenuPopupMenuWillBecomeVisible*(this: WorkAreaJTreeJPanel, evt: PopupMenuEvent)
method copyJMenuItemMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent)
method deleteJMenuItemMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent)
method workAreaPropertiesJPanelMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent)

import org/allbinary/graphics/j2me/workarea/canvas/CanvasTreeLabel as CanvasTreeLabelModule
export CanvasTreeLabelModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent as MyCanvasEventModule
export MyCanvasEventModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventService as MyCanvasEventServiceModule
export MyCanvasEventServiceModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventSource as MyCanvasEventSourceModule
export MyCanvasEventSourceModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEvent as MyGraphicItemEventModule
export MyGraphicItemEventModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventService as MyGraphicItemEventServiceModule
export MyGraphicItemEventServiceModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventSource as MyGraphicItemEventSourceModule
export MyGraphicItemEventSourceModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsWorkAreaJTreeJPanel(this: WorkAreaJTreeJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    discard

proc initWorkAreaJTreeJPanel*(this: WorkAreaJTreeJPanel, workAreaName: string) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsWorkAreaJTreeJPanel()
        this.initComponents()
        this.rootTreeNode = newDefaultMutableTreeNode(workAreaName)
        this.workAreaPropertiesJPanel.removeAll()
        this.updateTree()
        this.highlightedBasicArrayList = newBasicArrayListD()

proc newWorkAreaJTreeJPanel*(workAreaName: string): WorkAreaJTreeJPanel =
    result = jnewNamed(WorkAreaJTreeJPanel(), "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel")
    initWorkAreaJTreeJPanel(result, workAreaName)

method add*(this: WorkAreaJTreeJPanel, treeNode: MutableTreeNode) =
        this.rootTreeNode.add(treeNode)

method updateTree*(this: WorkAreaJTreeJPanel) =
        this.workAreaJTree = newJTree(this.rootTreeNode)
        this.workAreaJTree.addMouseListener(newWorkAreaJTreeJPanel_Anon_updateTree_1(this))
        this.workAreaPropertiesJPanel.removeAll()
        this.workAreaPropertiesJPanel.add(this.workAreaJTree)

method getNode*(this: WorkAreaJTreeJPanel, treePathArray: JArray[TreePath]): BasicArrayList {.discardable.} =
        var basicArrayList: BasicArrayList = newBasicArrayListD()
        if (not jIsNil(treePathArray)):
            block:
                var index: int32 = 0
                while index < treePathArray.length:
                    defer: index = index +% 1
                    basicArrayList.add(this.getNode(treePathArray[index]))
        return basicArrayList

method getNode*(this: WorkAreaJTreeJPanel, treePath: TreePath): DefaultMutableTreeNode {.discardable.} =
        if (not jIsNil(treePath)):
            var obj: JArray[JObject] = treePath.getPath()
            if (not jIsNil(obj)):
                var node: DefaultMutableTreeNode = DefaultMutableTreeNode(JObject(obj[obj.length -% 1]))
                return node
        return nil

method deselectAll*(this: WorkAreaJTreeJPanel) =
        var size: int32 = this.highlightedBasicArrayList.size()
        this.logUtil.putF(jstr("size: ") & jstr(size), this, "deselectAll")
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var node: DefaultMutableTreeNode = DefaultMutableTreeNode(JObject(this.highlightedBasicArrayList.get(index)))
                MyGraphicItemEventService.fire(newMyGraphicItemEvent(JObject(JObject(newMyGraphicItemEventSource(MyGraphicItemEventService.DESELECT, node)))))
        this.highlightedBasicArrayList.clear()

method selectGraphicItem*(this: WorkAreaJTreeJPanel, node: DefaultMutableTreeNode) =
        this.highlightedBasicArrayList.add(node)
        MyGraphicItemEventService.fire(newMyGraphicItemEvent(JObject(JObject(newMyGraphicItemEventSource(MyGraphicItemEventService.SELECT, node)))))

method removeGraphicItem*(this: WorkAreaJTreeJPanel, node: DefaultMutableTreeNode) =
        MyGraphicItemEventService.fire(newMyGraphicItemEvent(JObject(JObject(newMyGraphicItemEventSource(MyGraphicItemEventService.DELETE, node)))))

method removeCanvas*(this: WorkAreaJTreeJPanel, node: DefaultMutableTreeNode) =
        MyCanvasEventService.fire(newMyCanvasEvent(JObject(JObject(newMyCanvasEventSource(MyCanvasEventService.DELETE, node)))))

method remove*(this: WorkAreaJTreeJPanel, treePath: TreePath) =
        var node: DefaultMutableTreeNode = this.getNode(treePath)
        if (not jIsNil(node)):
            if (node.getUserObject() of CanvasTreeLabel):
                this.removeCanvas(node)
                discard
            else:
                this.removeGraphicItem(node)
        var parent: DefaultMutableTreeNode = DefaultMutableTreeNode(JObject(node.getParent()))
        parent.remove(node)

method copy*(this: WorkAreaJTreeJPanel) =
        var treePath: TreePath = this.workAreaJTree.getSelectionPath()
        this.copy(treePath)
        this.updateTree()
        this.expand()
        this.repaint()

method copy*(this: WorkAreaJTreeJPanel, treePath: TreePath) =
        var node: DefaultMutableTreeNode = this.getNode(treePath)
        if (not jIsNil(node)):
            if (node.getUserObject() of CanvasTreeLabel):
                MyCanvasEventService.fire(newMyCanvasEvent(JObject(JObject(newMyCanvasEventSource(MyCanvasEventService.DUPLICATE, node)))))
                discard
            else:
                MyGraphicItemEventService.fire(newMyGraphicItemEvent(JObject(JObject(newMyGraphicItemEventSource(MyGraphicItemEventService.DUPLICATE, node)))))

method rotate*(this: WorkAreaJTreeJPanel, treePath: TreePath, angle: float64) =
        var node: DefaultMutableTreeNode = this.getNode(treePath)
        if (not jIsNil(node)):
            if (node.getUserObject() of CanvasTreeLabel):
                MyCanvasEventService.fire(newMyCanvasEvent(JObject(JObject(newMyCanvasEventSource(MyCanvasEventService.ROTATE, angle, node)))))
                discard
            else:
                MyGraphicItemEventService.fire(newMyGraphicItemEvent(JObject(JObject(newMyGraphicItemEventSource(MyGraphicItemEventService.ROTATE, angle, node)))))

method getRootTreeNode*(this: WorkAreaJTreeJPanel): MutableTreeNode {.discardable.} =
        return this.rootTreeNode

method expand*(this: WorkAreaJTreeJPanel) =
        this.workAreaJTree.expandRow(0)
        this.workAreaJTree.expandRow(1)

method expand*(this: WorkAreaJTreeJPanel, treePath: TreePath) =
        this.workAreaJTree.expandPath(treePath)

method initComponents*(this: WorkAreaJTreeJPanel) =
        this.itemJPopupMenu = newJPopupMenu()
        this.deleteJMenuItem = newJMenuItem()
        this.copyJMenuItem = newJMenuItem()
        this.rotateJMenuItem = newJMenuItem()
        this.itemJScrollPane1 = newJScrollPane()
        this.workAreaPropertiesJPanel = newJPanel()
        this.itemJPopupMenu.addPopupMenuListener(newWorkAreaJTreeJPanel_Anon_initComponents_1(this))
        this.deleteJMenuItem.setText("Delete")
        this.deleteJMenuItem.addMouseListener(newWorkAreaJTreeJPanel_Anon_initComponents_2(this))
        this.itemJPopupMenu.add(this.deleteJMenuItem)
        this.copyJMenuItem.setText("Copy")
        this.copyJMenuItem.addMouseListener(newWorkAreaJTreeJPanel_Anon_initComponents_3(this))
        this.itemJPopupMenu.add(this.copyJMenuItem)
        this.rotateJMenuItem.setText("Rotate 45*")
        this.rotateJMenuItem.addMouseListener(newWorkAreaJTreeJPanel_Anon_initComponents_4(this))
        this.itemJPopupMenu.add(this.rotateJMenuItem)
        this.setLayout(newGridLayout(1, 1))
        this.workAreaPropertiesJPanel.addMouseListener(newWorkAreaJTreeJPanel_Anon_initComponents_5(this))
        this.workAreaPropertiesJPanel.setLayout(newGridLayout(1, 0))
        this.itemJScrollPane1.setViewportView(this.workAreaPropertiesJPanel)
        this.add(this.itemJScrollPane1)

method rotateJMenuItemMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent) =
        try:
            var treePath: TreePath = this.workAreaJTree.getSelectionPath()
            this.rotate(treePath, 45)
            this.updateTree()
            this.expand()
            this.repaint()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "rotateJMenuItemMousePressed", e)

method workAreaJTreeMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent) =
        try:
            var selectedTreePathArray: JArray[TreePath] = this.workAreaJTree.getSelectionPaths()
            var list: BasicArrayList = this.getNode(selectedTreePathArray)
            if list.size() > 0:
                if (evt.getModifiers() and evt.BUTTON3_MASK) == evt.BUTTON3_MASK:
                    block:
                        var index: int32 = 0
                        while index < selectedTreePathArray.length:
                            defer: index = index +% 1
                            var defaultMutableTreeNode: DefaultMutableTreeNode = DefaultMutableTreeNode(JObject(list.get(index)))
                            if (defaultMutableTreeNode.getUserObject() of CanvasTreeLabel):
                                this.itemJPopupMenu.show(this, evt.getX(), evt.getY())
                                discard
                            else:
                                this.itemJPopupMenu.show(this, evt.getX(), evt.getY())
                if (evt.getModifiers() and evt.BUTTON1_MASK) == evt.BUTTON1_MASK:
                    this.deselectAll()
                    block:
                        var index: int32 = 0
                        while index < selectedTreePathArray.length:
                            defer: index = index +% 1
                            var defaultMutableTreeNode: DefaultMutableTreeNode = DefaultMutableTreeNode(JObject(list.get(index)))
                            if (defaultMutableTreeNode.getUserObject() of CanvasTreeLabel):
                                MyCanvasEventService.fire(newMyCanvasEvent(JObject(JObject(newMyCanvasEventSource(MyCanvasEventService.SELECT, defaultMutableTreeNode)))))
                                discard
                            else:
                                this.selectGraphicItem(defaultMutableTreeNode)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "workAreaJTreeMousePressed", e)

method itemJPopupMenuPopupMenuWillBecomeInvisible*(this: WorkAreaJTreeJPanel, evt: PopupMenuEvent) =
        discard

method itemJPopupMenuPopupMenuWillBecomeVisible*(this: WorkAreaJTreeJPanel, evt: PopupMenuEvent) =
        discard

method copyJMenuItemMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent) =
        try:
            this.copy()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "copyJMenuItemMousePressed", e)

method deleteJMenuItemMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent) =
        try:
            var selectedTreePathArray: JArray[TreePath] = this.workAreaJTree.getSelectionPaths()
            block:
                var index: int32 = 0
                while index < selectedTreePathArray.length:
                    defer: index = index +% 1
                    var treePath: TreePath = selectedTreePathArray[index]
                    this.remove(treePath)
                    this.updateTree()
                    this.expand()
                    this.repaint()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteJMenuItemMousePressed", e)

method workAreaPropertiesJPanelMousePressed*(this: WorkAreaJTreeJPanel, evt: MouseEvent) =
        discard

when declared(newWorkAreaJTreeJPanelHook1):
    newWorkAreaJTreeJPanelHook1 = proc (workAreaName: string): JPanel = newWorkAreaJTreeJPanel(workAreaName)

