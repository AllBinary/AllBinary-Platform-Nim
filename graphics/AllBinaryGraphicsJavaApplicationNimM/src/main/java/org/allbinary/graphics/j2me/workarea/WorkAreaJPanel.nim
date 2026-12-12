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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/Runnable as RunnableModule
export RunnableModule
import java/util/EventListener as EventListenerModule
export EventListenerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/LinkedList as LinkedListModule
export LinkedListModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasJPanel as CanvasJPanelModule
export CanvasJPanelModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent as MyCanvasEventModule
export MyCanvasEventModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventListener as MyCanvasEventListenerModule
export MyCanvasEventListenerModule
import org/allbinary/graphics/j2me/workarea/properties/PropertiesJPanel as PropertiesJPanelModule
export PropertiesJPanelModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import java/awt/GridBagConstraints as GridBagConstraintsModule
export GridBagConstraintsModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/event/KeyAdapter as KeyAdapterModule
export KeyAdapterModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanel_Anon_initComponents_1 as WorkAreaJPanel_Anon_initComponents_1Module
export WorkAreaJPanel_Anon_initComponents_1Module
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanelInterface as WorkAreaJPanelInterfaceModule
export WorkAreaJPanelInterfaceModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel as WorkAreaJTreeJPanelModule
export WorkAreaJTreeJPanelModule
import org/allbinary/graphics/j2me/workarea/Dimension as DimensionModule
export DimensionModule
import org/allbinary/graphics/j2me/workarea/WorkAreaDom as WorkAreaDomModule
export WorkAreaDomModule

type
    WorkAreaJPanel* = ref object of JPanel
        logUtil*: LogUtil
        canvasJPanelList*: LinkedList
        canvasHolderJPanel*: JPanel
        name*: string
        selectedFrame*: int32
        propertiesJPanel*: PropertiesJPanel
        workAreaJTreeJPanel*: WorkAreaJTreeJPanel
        isPlaying*: bool
        innerJPanel*: JPanel

converter jAsWorkAreaJPanelInterface*(value: WorkAreaJPanel): WorkAreaJPanelInterface = cast[WorkAreaJPanelInterface](value)
converter jAsKeyListener*(value: WorkAreaJPanel): KeyListener = cast[KeyListener](value)
converter jAsMyCanvasEventListener*(value: WorkAreaJPanel): MyCanvasEventListener = cast[MyCanvasEventListener](value)
converter jAsEventListener*(value: WorkAreaJPanel): EventListener = cast[EventListener](value)
proc newWorkAreaJPanel*(name: string, dimension: Dimension, x: int32, y: int32): WorkAreaJPanel
proc newWorkAreaJPanel*(workAreaDom: WorkAreaDom, dimension: Dimension): WorkAreaJPanel
proc initWorkAreaJPanel*(this: WorkAreaJPanel, name: string, dimension: Dimension, x: int32, y: int32)
proc initWorkAreaJPanel*(this: WorkAreaJPanel, workAreaDom: WorkAreaDom, dimension: Dimension)
method initMyComponents*(this: WorkAreaJPanel, dimension: Dimension)
method getCanvasHashMap*(this: WorkAreaJPanel): HashMap {.discardable.}
method play*(this: WorkAreaJPanel)
method stop*(this: WorkAreaJPanel)
method isPlaying*(this: WorkAreaJPanel): bool {.discardable.}
method getName*(this: WorkAreaJPanel): string {.discardable.}
method setName*(this: WorkAreaJPanel, value: string)
method disableCanvas*(this: WorkAreaJPanel)
method enableCanvas*(this: WorkAreaJPanel)
method deselect*(this: WorkAreaJPanel)
method select*(this: WorkAreaJPanel)
method changeZoom*(this: WorkAreaJPanel, factor: int32)
method getCurrentFrame*(this: WorkAreaJPanel): CanvasJPanel {.discardable.}
method initDuplicate*(this: WorkAreaJPanel, newCanvasJPanel: CanvasJPanel)
method duplicate*(this: WorkAreaJPanel, treeNode: MutableTreeNode)
method autoRotate*(this: WorkAreaJPanel, increments: int32, totalAngle: int32)
method explodeAll*(this: WorkAreaJPanel)
method autoExplode*(this: WorkAreaJPanel, numberOfFrames: int32, explodeType: int32)
method autoMirror*(this: WorkAreaJPanel)
method select*(this: WorkAreaJPanel, index: int32)
method select*(this: WorkAreaJPanel, treeNode: MutableTreeNode)
proc getDocument*(t: typedesc[WorkAreaJPanel]): Document {.discardable.}
method toDocument*(this: WorkAreaJPanel): Document {.discardable.}
method initComponents*(this: WorkAreaJPanel)
method innerJPanelKeyReleased*(this: WorkAreaJPanel, evt: KeyEvent)
method innerJPanelKeyPressed*(this: WorkAreaJPanel, evt: KeyEvent)
method innerJPanelKeyTyped*(this: WorkAreaJPanel, evt: KeyEvent)
method keyPressed*(this: WorkAreaJPanel, keyEvent: KeyEvent)
method keyReleased*(this: WorkAreaJPanel, keyEvent: KeyEvent)
method keyTyped*(this: WorkAreaJPanel, keyEvent: KeyEvent)
method delete*(this: WorkAreaJPanel, evt: MyCanvasEvent)
method duplicate*(this: WorkAreaJPanel, evt: MyCanvasEvent)
method select*(this: WorkAreaJPanel, evt: MyCanvasEvent)
method rotate*(this: WorkAreaJPanel, evt: MyCanvasEvent)
method explode*(this: WorkAreaJPanel, evt: MyCanvasEvent)
method autoExplode*(this: WorkAreaJPanel, evt: MyCanvasEvent)
method center*(this: WorkAreaJPanel)
method center*(this: WorkAreaJPanel, evt: MyCanvasEvent)
method run*(this: WorkAreaJPanel)

import org/allbinary/dom/DomHelper as DomHelperModule
export DomHelperModule
import org/allbinary/graphics/j2me/StatusFactory as StatusFactoryModule
export StatusFactoryModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasDom as CanvasDomModule
export CanvasDomModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventService as MyCanvasEventServiceModule
export MyCanvasEventServiceModule
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel as ToolJPanelModule
export ToolJPanelModule
import org/allbinary/log/LOGGING as LOGGINGModule
export LOGGINGModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/system/hardware/components/Component as ComponentModule
export ComponentModule
import org/allbinary/graphics/j2me/workarea/GridBagLayout as GridBagLayoutModule
export GridBagLayoutModule

var WorkAreaJPanel_documentValue: Document
var WorkAreaJPanel_documentSet = false
var WorkAreaJPanel_documentFailed = false
proc document*(t: typedesc[WorkAreaJPanel]): Document =
    if not WorkAreaJPanel_documentSet:
        WorkAreaJPanel_documentSet = true
        try:
            WorkAreaJPanel_documentValue = nil
        except JException:
            WorkAreaJPanel_documentFailed = true
            raise
    elif WorkAreaJPanel_documentFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkAreaJPanel")
    WorkAreaJPanel_documentValue
proc `document=`*(t: typedesc[WorkAreaJPanel], value: Document) =
    WorkAreaJPanel_documentSet = true
    WorkAreaJPanel_documentValue = value


# Java field initializers run after the base initializer
proc initFieldsWorkAreaJPanel(this: WorkAreaJPanel) =
    this.logUtil = LogUtil.getInstance()
    
    
    this.name = ""
    this.selectedFrame = 0
    
    
    this.isPlaying = false
    
    discard

proc initWorkAreaJPanel*(this: WorkAreaJPanel, name: string, dimension: Dimension, x: int32, y: int32) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsWorkAreaJPanel()
        try:
            this.initComponents()
            this.name = name
            this.initMyComponents(dimension)
            this.workAreaJTreeJPanel = newWorkAreaJTreeJPanel(this.name)
            var canvasJPanel: CanvasJPanel = newCanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), x, y)
            this.canvasJPanelList.add(canvasJPanel)
            this.selectedFrame = 0
            this.propertiesJPanel.set(this.workAreaJTreeJPanel)
            this.canvasHolderJPanel.add(Component(JObject(canvasJPanel)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc newWorkAreaJPanel*(name: string, dimension: Dimension, x: int32, y: int32): WorkAreaJPanel =
    result = jnewNamed(WorkAreaJPanel(), "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel")
    initWorkAreaJPanel(result, name, dimension, x, y)

proc initWorkAreaJPanel*(this: WorkAreaJPanel, workAreaDom: WorkAreaDom, dimension: Dimension) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsWorkAreaJPanel()
        try:
            this.initComponents()
            this.name = workAreaDom.getName()
            this.initMyComponents(dimension)
            var canvasNodeList: BasicArrayList = workAreaDom.getCanvasNodes()
            var numberOfFrames: int32 = canvasNodeList.size()
            block:
                var index: int32 = 0
                while index < numberOfFrames:
                    defer: index = index +% 1
                    var node: Node = Node(JObject(canvasNodeList.get(index)))
                    var canvasJPanel: CanvasJPanel = newCanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), newCanvasDom(node))
                    this.canvasJPanelList.add(canvasJPanel)
            this.selectedFrame = 0
            this.canvasHolderJPanel.add(Component(JObject(this.getCurrentFrame())))
            this.propertiesJPanel.set(this.workAreaJTreeJPanel)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.LOADINGERROR):
                this.logUtil.put("Constructor Error", this, "WorkAreaJPanel", e)
            raise e

proc newWorkAreaJPanel*(workAreaDom: WorkAreaDom, dimension: Dimension): WorkAreaJPanel =
    result = jnewNamed(WorkAreaJPanel(), "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel")
    initWorkAreaJPanel(result, workAreaDom, dimension)

method initMyComponents*(this: WorkAreaJPanel, dimension: Dimension) =
        this.workAreaJTreeJPanel = newWorkAreaJTreeJPanel(this.name)
        this.canvasHolderJPanel = newJPanel()
        this.canvasHolderJPanel.setSize(dimension)
        this.canvasHolderJPanel.setLayout(newGridLayout(1, 1))
        this.setSize(dimension)
        this.canvasJPanelList = newLinkedList()
        var gridBagLayout: GridBagLayout = newGridBagLayout()
        var gridBagConstraints: GridBagConstraints = newGridBagConstraints()
        this.innerJPanel.setLayout(gridBagLayout)
        gridBagConstraints.gridx = 0
        gridBagConstraints.gridy = 0
        gridBagConstraints.gridwidth = 1
        gridBagConstraints.fill = GridBagConstraints.BOTH
        gridBagConstraints.weightx = .05
        gridBagConstraints.weighty = .05
        var toolJPanel: ToolJPanel = newToolJPanel()
        gridBagLayout.setConstraints(toolJPanel, gridBagConstraints)
        this.innerJPanel.add(toolJPanel)
        gridBagConstraints = newGridBagConstraints()
        gridBagConstraints.gridx = 1
        gridBagConstraints.gridy = 0
        gridBagConstraints.gridwidth = 6
        gridBagConstraints.fill = GridBagConstraints.BOTH
        gridBagConstraints.weightx = 1
        gridBagConstraints.weighty = 1
        gridBagLayout.setConstraints(this.canvasHolderJPanel, gridBagConstraints)
        this.innerJPanel.add(this.canvasHolderJPanel)
        gridBagConstraints = newGridBagConstraints()
        gridBagConstraints.gridx = 8
        gridBagConstraints.gridy = 0
        gridBagConstraints.gridwidth = GridBagConstraints.REMAINDER
        gridBagConstraints.fill = GridBagConstraints.BOTH
        gridBagConstraints.weightx = .1
        gridBagConstraints.weighty = .1
        this.propertiesJPanel = newPropertiesJPanel()
        gridBagLayout.setConstraints(this.propertiesJPanel, gridBagConstraints)
        this.innerJPanel.add(this.propertiesJPanel)
        MyCanvasEventService.addListener(MyCanvasEventListener(JObject(this)))

method getCanvasHashMap*(this: WorkAreaJPanel): HashMap {.discardable.} =
        let canvasJPanelHashMap: HashMap = StdUtil.getInstance().createHashMap()
        let size: int32 = this.canvasJPanelList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.canvasJPanelList.get(index)))
                canvasJPanelHashMap.put(canvasJPanel.getTreeNode(), index)
        return canvasJPanelHashMap

method play*(this: WorkAreaJPanel) =
        this.isPlaying = true

method stop*(this: WorkAreaJPanel) =
        this.isPlaying = false

method isPlaying*(this: WorkAreaJPanel): bool {.discardable.} =
        return this.isPlaying

method getName*(this: WorkAreaJPanel): string {.discardable.} =
        return this.name

method setName*(this: WorkAreaJPanel, value: string) =
        this.name = value

method disableCanvas*(this: WorkAreaJPanel) =
        this.canvasHolderJPanel.removeAll()

method enableCanvas*(this: WorkAreaJPanel) =
        this.canvasHolderJPanel.add(Component(JObject(this.getCurrentFrame())))

method deselect*(this: WorkAreaJPanel) =
        jSuperStatement(procCall(JPanel(this).setVisible(false)))

method select*(this: WorkAreaJPanel) =
        jSuperStatement(procCall(JPanel(this).setVisible(true)))
        if this.canvasHolderJPanel.getComponentCount() == 1:
            let component: Component = this.canvasHolderJPanel.getComponent(0)
            if (not jIsNil(component)):
                component.repaint()

method changeZoom*(this: WorkAreaJPanel, factor: int32) =
        let size: int32 = this.canvasJPanelList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.canvasJPanelList.get(index)))
                canvasJPanel.getGrid().setZoom(canvasJPanel.getGrid().getZoom() +% factor)

method getCurrentFrame*(this: WorkAreaJPanel): CanvasJPanel {.discardable.} =
        return CanvasJPanel(JObject(this.canvasJPanelList.get(this.selectedFrame)))

method initDuplicate*(this: WorkAreaJPanel, newCanvasJPanel: CanvasJPanel) =
        if (not jIsNil(newCanvasJPanel)):
            this.canvasJPanelList.add(newCanvasJPanel)
            this.select(this.canvasJPanelList.size() -% 1)

method duplicate*(this: WorkAreaJPanel, treeNode: MutableTreeNode) =
        var canvasJPanelHashMap: HashMap = this.getCanvasHashMap()
        if canvasJPanelHashMap.containsKey(treeNode):
            var frameInteger: int32 = jUnboxInteger(canvasJPanelHashMap.get(treeNode))
            var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.canvasJPanelList.get(frameInteger.intValue())))
            this.initDuplicate(canvasJPanel.duplicate())

method autoRotate*(this: WorkAreaJPanel, increments: int32, totalAngle: int32) =
        var incrementAngle: int32 = (totalAngle div increments)
        block:
            var index: int32 = 1
            while index < increments:
                defer: index = index +% 1
                var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.getCurrentFrame()))
                var newCanvasJPanel: CanvasJPanel = canvasJPanel.duplicate()
                newCanvasJPanel.setAngle(float64(incrementAngle *% index))
                this.initDuplicate(newCanvasJPanel)

method explodeAll*(this: WorkAreaJPanel) =
        var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.getCurrentFrame()))
        canvasJPanel.explodeAll()

method autoExplode*(this: WorkAreaJPanel, numberOfFrames: int32, explodeType: int32) =
        block:
            var index: int32 = 1
            while index < numberOfFrames:
                defer: index = index +% 1
                var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.getCurrentFrame()))
                var newCanvasJPanel: CanvasJPanel = canvasJPanel.duplicate()
                newCanvasJPanel.explode(index +% 1, explodeType)
                this.initDuplicate(newCanvasJPanel)

method autoMirror*(this: WorkAreaJPanel) =
        var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.getCurrentFrame()))
        var newCanvasJPanel: CanvasJPanel = canvasJPanel.duplicate()
        newCanvasJPanel.mirror()
        this.initDuplicate(newCanvasJPanel)

method select*(this: WorkAreaJPanel, index: int32) =
        if index < this.canvasJPanelList.size():
            var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.canvasJPanelList.get(index)))
            if (not jIsNil(canvasJPanel)):
                this.canvasHolderJPanel.removeAll()
                this.canvasHolderJPanel.add(canvasJPanel)
                this.selectedFrame = index
                canvasJPanel.changed()
                this.canvasHolderJPanel.repaint()
                canvasJPanel.repaint()

method select*(this: WorkAreaJPanel, treeNode: MutableTreeNode) =
        var canvasJPanelHashMap: HashMap = this.getCanvasHashMap()
        var frameInteger: int32 = jUnboxInteger(canvasJPanelHashMap.get(treeNode))
        if (not jIsNil(frameInteger)):
            this.select(frameInteger.intValue())

proc getDocument*(t: typedesc[WorkAreaJPanel]): Document {.discardable.} =
        return WorkAreaJPanel.document

method toDocument*(this: WorkAreaJPanel): Document {.discardable.} =
        WorkAreaJPanel.document = DomHelper.getInstance().createDocument()
        var workAreaNode: Node = WorkAreaJPanel.document.createElement(WorkAreaDom.WORKAREA)
        var nameNode: Node = WorkAreaJPanel.document.createElement(WorkAreaDom.NAME)
        var nameTextNode: Node = WorkAreaJPanel.document.createTextNode(this.name)
        nameNode.appendChild(nameTextNode)
        var framesNode: Node = WorkAreaJPanel.document.createElement(WorkAreaDom.FRAMES)
        let size: int32 = this.canvasJPanelList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.canvasJPanelList.get(index)))
                framesNode.appendChild(canvasJPanel.toDom())
        workAreaNode.appendChild(nameNode)
        workAreaNode.appendChild(framesNode)
        WorkAreaJPanel.document.appendChild(workAreaNode)
        return WorkAreaJPanel.document

method initComponents*(this: WorkAreaJPanel) =
        this.innerJPanel = newJPanel()
        this.setLayout(newGridLayout(1, 1))
        this.innerJPanel.addKeyListener(newWorkAreaJPanel_Anon_initComponents_1(this))
        this.add(this.innerJPanel)

method innerJPanelKeyReleased*(this: WorkAreaJPanel, evt: KeyEvent) =
        StatusFactory.getInstance().setStatus("Key Pressed1")

method innerJPanelKeyPressed*(this: WorkAreaJPanel, evt: KeyEvent) =
        StatusFactory.getInstance().setStatus("Key Pressed2")

method innerJPanelKeyTyped*(this: WorkAreaJPanel, evt: KeyEvent) =
        StatusFactory.getInstance().setStatus("Key Pressed3")

method keyPressed*(this: WorkAreaJPanel, keyEvent: KeyEvent) =
        this.getCurrentFrame().keyPressed(keyEvent)

method keyReleased*(this: WorkAreaJPanel, keyEvent: KeyEvent) =
        discard

method keyTyped*(this: WorkAreaJPanel, keyEvent: KeyEvent) =
        discard

method delete*(this: WorkAreaJPanel, evt: MyCanvasEvent) =
        var canvasJPanelHashMap: HashMap = this.getCanvasHashMap()
        if canvasJPanelHashMap.containsKey(evt.getTreeNode()):
            this.canvasHolderJPanel.removeAll()
            var frameInt: int32 = jUnboxInteger(canvasJPanelHashMap.get(evt.getTreeNode()))
            this.canvasJPanelList.remove(frameInt.intValue())
            this.select(frameInt.intValue())

method duplicate*(this: WorkAreaJPanel, evt: MyCanvasEvent) =
        this.duplicate(evt.getTreeNode())

method select*(this: WorkAreaJPanel, evt: MyCanvasEvent) =
        this.select(evt.getTreeNode())
        StatusFactory.getInstance().setStatus("Frame Selected")

method rotate*(this: WorkAreaJPanel, evt: MyCanvasEvent) =
        var canvasJPanelHashMap: HashMap = this.getCanvasHashMap()
        var treeNode: MutableTreeNode = evt.getTreeNode()
        var frameInt: int32 = jUnboxInteger(canvasJPanelHashMap.get(evt.getTreeNode()))
        var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.canvasJPanelList.get(frameInt.intValue())))
        if (not jIsNil(canvasJPanel)):
            canvasJPanel.addAngle(evt.getAngle())
            this.select(frameInt.intValue())
        StatusFactory.getInstance().setStatus("Canvas Rotated")

method explode*(this: WorkAreaJPanel, evt: MyCanvasEvent) =
        this.explodeAll()

method autoExplode*(this: WorkAreaJPanel, evt: MyCanvasEvent) =
        this.autoExplode(10, 0)

method center*(this: WorkAreaJPanel) =
        var canvasJPanel: CanvasJPanel = CanvasJPanel(JObject(this.getCurrentFrame()))
        canvasJPanel.center()

method center*(this: WorkAreaJPanel, evt: MyCanvasEvent) =
        this.center()

method run*(this: WorkAreaJPanel) =
        try:
            while true:
                if this.isPlaying():
                    let size: int32 = this.canvasJPanelList.size()
                    block:
                        var index: int32 = 0
                        while index < size:
                            defer: index = index +% 1
                            if (not this.isPlaying()):
                                break
                            this.select(index)
                            JThread.sleep(100)
                else:
                    JThread.sleep(500)
                JThread.sleep(250)
        except CatchableError as jcaught:
            discard

when defined(jStaticCheck):
    proc jStaticCheckWorkAreaJPanel() {.used.} =
        discard WorkAreaJPanel.getDocument()
        discard WorkAreaJPanel.document


when defined(jClinits):
    proc jclinitWorkAreaJPanel*() =
        discard WorkAreaJPanel.document


when declared(newWorkAreaJPanelHook4):
    newWorkAreaJPanelHook4 = proc (name: string, dimension: Dimension, x: int32, y: int32): JPanel = newWorkAreaJPanel(name, dimension, x, y)

when declared(newWorkAreaJPanelHook2):
    newWorkAreaJPanelHook2 = proc (workAreaDom: WorkAreaDom, dimension: Dimension): JPanel = newWorkAreaJPanel(workAreaDom, dimension)

