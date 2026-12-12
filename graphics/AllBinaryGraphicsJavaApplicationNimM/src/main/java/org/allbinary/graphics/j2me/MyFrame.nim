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
# package org.allbinary.graphics.j2me

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/Runnable as RunnableModule
export RunnableModule
import java/io/File as FileModule
export FileModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/XslHelper as XslHelperModule
export XslHelperModule
import org/allbinary/graphics/j2me/dialog/RotateJDialog as RotateJDialogModule
export RotateJDialogModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanelInterface as WorkAreaJPanelInterfaceModule
export WorkAreaJPanelInterfaceModule
import org/allbinary/gui/dialog/FileJDialog as FileJDialogModule
export FileJDialogModule
import org/allbinary/gui/dialog/FileJDialogListenerInterface as FileJDialogListenerInterfaceModule
export FileJDialogListenerInterfaceModule
import org/allbinary/gui/dialog/HashMapJDialogListenerInterface as HashMapJDialogListenerInterfaceModule
export HashMapJDialogListenerInterfaceModule
import org/allbinary/logic/communication/log/GuiLog as GuiLogModule
export GuiLogModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/BorderLayout as BorderLayoutModule
export BorderLayoutModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import java/awt/event/KeyListener as KeyListenerModule
export KeyListenerModule
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import java/awt/event/WindowAdapter as WindowAdapterModule
export WindowAdapterModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_1 as MyFrame_Anon_initComponents_1Module
export MyFrame_Anon_initComponents_1Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_2 as MyFrame_Anon_initComponents_2Module
export MyFrame_Anon_initComponents_2Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_3 as MyFrame_Anon_initComponents_3Module
export MyFrame_Anon_initComponents_3Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_4 as MyFrame_Anon_initComponents_4Module
export MyFrame_Anon_initComponents_4Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_5 as MyFrame_Anon_initComponents_5Module
export MyFrame_Anon_initComponents_5Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_6 as MyFrame_Anon_initComponents_6Module
export MyFrame_Anon_initComponents_6Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_7 as MyFrame_Anon_initComponents_7Module
export MyFrame_Anon_initComponents_7Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_8 as MyFrame_Anon_initComponents_8Module
export MyFrame_Anon_initComponents_8Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_9 as MyFrame_Anon_initComponents_9Module
export MyFrame_Anon_initComponents_9Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_10 as MyFrame_Anon_initComponents_10Module
export MyFrame_Anon_initComponents_10Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_11 as MyFrame_Anon_initComponents_11Module
export MyFrame_Anon_initComponents_11Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_12 as MyFrame_Anon_initComponents_12Module
export MyFrame_Anon_initComponents_12Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_13 as MyFrame_Anon_initComponents_13Module
export MyFrame_Anon_initComponents_13Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_14 as MyFrame_Anon_initComponents_14Module
export MyFrame_Anon_initComponents_14Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_15 as MyFrame_Anon_initComponents_15Module
export MyFrame_Anon_initComponents_15Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_16 as MyFrame_Anon_initComponents_16Module
export MyFrame_Anon_initComponents_16Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_17 as MyFrame_Anon_initComponents_17Module
export MyFrame_Anon_initComponents_17Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_18 as MyFrame_Anon_initComponents_18Module
export MyFrame_Anon_initComponents_18Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_19 as MyFrame_Anon_initComponents_19Module
export MyFrame_Anon_initComponents_19Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_20 as MyFrame_Anon_initComponents_20Module
export MyFrame_Anon_initComponents_20Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_21 as MyFrame_Anon_initComponents_21Module
export MyFrame_Anon_initComponents_21Module
import org/allbinary/graphics/j2me/MyFrame_Anon_initComponents_22 as MyFrame_Anon_initComponents_22Module
export MyFrame_Anon_initComponents_22Module

type
    MyFrame* = ref object of JFrame
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        guiLog*: GuiLog
        xslHelper*: XslHelper
        JAVA_TEMPLATE*: string
        SAVEEXTENSION*: string
        JAVAEXTENSION*: string
        fileJDialog*: FileJDialog
        rotateJDialog*: RotateJDialog
        animateJButton*: JButton
        autoDamageJMenuItem*: JMenuItem
        autoExplodeJMenuItem*: JMenuItem
        autoGrowJMenuItem*: JMenuItem
        autoRotateGenerationJMenuItem*: JMenuItem
        autoSheildMenuItem*: JMenuItem
        autoShrinkJMenuItem*: JMenuItem
        centerJMenuItem*: JMenuItem
        copyJMenuItem1*: JMenuItem
        exitJMenuItem*: JMenuItem
        explodeAllJMenuItem*: JMenuItem
        exportJMenuItem1*: JMenuItem
        fileJMenu*: JMenu
        frameJMenu*: JMenu
        generateJMenu*: JMenu
        insertAfterJMenuItem*: JMenuItem
        insertBeforeJMenuItem*: JMenuItem
        jButton1*: JButton
        jButton2*: JButton
        jButton3*: JButton
        jButton4*: JButton
        jButton41*: JButton
        jButton5*: JButton
        jMenu1*: JMenu
        jMenuItem1*: JMenuItem
        jPanel1*: JPanel
        jTabbedPane*: JTabbedPane
        jToolBar1*: JToolBar
        mainJPanel*: JPanel
        menuJMenuBar*: JMenuBar
        newJMenuItem*: JMenuItem
        nextFrameJMenuItem*: JMenuItem
        objectJMenu*: JMenu
        openJButton*: JButton
        openJMenuItem*: JMenuItem
        playJButton*: JButton
        previousFrameJMenuItem*: JMenuItem
        removeJMenuItem*: JMenuItem
        saveAsJMenuItem*: JMenuItem
        saveJButton*: JButton
        saveJMenuItem*: JMenuItem
        statusJPanel*: JPanel
        stopJjButton*: JButton
        viewJMenu*: JMenu
        zoomInJMenuItem*: JMenuItem
        zoomOutJMenuItem*: JMenuItem

converter jAsFileJDialogListenerInterface*(value: MyFrame): FileJDialogListenerInterface = cast[FileJDialogListenerInterface](value)
converter jAsHashMapJDialogListenerInterface*(value: MyFrame): HashMapJDialogListenerInterface = cast[HashMapJDialogListenerInterface](value)
converter jAsKeyListener*(value: MyFrame): KeyListener = cast[KeyListener](value)
proc newMyFrame*(): MyFrame
proc initMyFrame*(this: MyFrame)
method initComponents*(this: MyFrame)
method explodeAllJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent)
method autoExplodeJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent)
method stopJjButtonMousePressed*(this: MyFrame, evt: MouseEvent)
method playJButtonMousePressed*(this: MyFrame, evt: MouseEvent)
method autoRotateGenerationJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent)
method zoomOutJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent)
method zoomInJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent)
method openJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent)
method exportJMenuItem1ActionPerformed*(this: MyFrame, evt: ActionEvent)
method saveJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent)
method jTabbedPaneStateChanged*(this: MyFrame, evt: ChangeEvent)
method frameJMenuActionPerformed*(this: MyFrame, evt: ActionEvent)
method exitJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent)
method newJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent)
method fileJMenuActionPerformed*(this: MyFrame, evt: ActionEvent)
method exitForm*(this: MyFrame, evt: WindowEvent)
method openJButtonActionPerformed*(this: MyFrame, evt: ActionEvent)
method jButton2ActionPerformed*(this: MyFrame, evt: ActionEvent)
method centerJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent)
method saveJButtonActionPerformed*(this: MyFrame, evt: ActionEvent)
method jButton1ActionPerformed*(this: MyFrame, evt: ActionEvent)
method jMenuItem1ActionPerformed*(this: MyFrame, evt: ActionEvent)
method onFiles*(this: MyFrame, files: JArray[JFile])
method newGraphics*(this: MyFrame)
method openGraphics*(this: MyFrame)
method `export`*(this: MyFrame)
method save*(this: MyFrame)
method onHashMap*(this: MyFrame, hashMap: HashMap)
method getSelectedWorkArea*(this: MyFrame): WorkAreaJPanelInterface {.discardable.}
method updateSelectedWorkArea*(this: MyFrame)
method add*(this: MyFrame, newCanvasInterface: WorkAreaJPanelInterface)
method keyPressed*(this: MyFrame, keyEvent: KeyEvent)
method keyReleased*(this: MyFrame, keyEvent: KeyEvent)
method keyTyped*(this: MyFrame, keyEvent: KeyEvent)
proc main*(t: typedesc[MyFrame], args: JArray[string])

var MyFrame_MAXWORKAREASValue: int32
var MyFrame_MAXWORKAREASSet = false
var MyFrame_MAXWORKAREASFailed = false
proc MAXWORKAREAS*(t: typedesc[MyFrame]): int32 =
    if not MyFrame_MAXWORKAREASSet:
        MyFrame_MAXWORKAREASSet = true
        try:
            MyFrame_MAXWORKAREASValue = 10
        except JException:
            MyFrame_MAXWORKAREASFailed = true
            raise
    elif MyFrame_MAXWORKAREASFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyFrame")
    MyFrame_MAXWORKAREASValue

var MyFrame_numberOfWorkAreasValue: int32
var MyFrame_numberOfWorkAreasSet = false
var MyFrame_numberOfWorkAreasFailed = false
proc numberOfWorkAreas*(t: typedesc[MyFrame]): int32 =
    if not MyFrame_numberOfWorkAreasSet:
        MyFrame_numberOfWorkAreasSet = true
        try:
            MyFrame_numberOfWorkAreasValue = 0
        except JException:
            MyFrame_numberOfWorkAreasFailed = true
            raise
    elif MyFrame_numberOfWorkAreasFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyFrame")
    MyFrame_numberOfWorkAreasValue
proc `numberOfWorkAreas=`*(t: typedesc[MyFrame], value: int32) =
    MyFrame_numberOfWorkAreasSet = true
    MyFrame_numberOfWorkAreasValue = value

var MyFrame_PATHValue: string
var MyFrame_PATHSet = false
var MyFrame_PATHFailed = false
proc PATH*(t: typedesc[MyFrame]): string =
    if not MyFrame_PATHSet:
        MyFrame_PATHSet = true
        try:
            MyFrame_PATHValue = "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
        except JException:
            MyFrame_PATHFailed = true
            raise
    elif MyFrame_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyFrame")
    MyFrame_PATHValue

import org/allbinary/dom/DomHelper as DomHelperModule
export DomHelperModule
import org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog as NewWorkAreaJDialogModule
export NewWorkAreaJDialogModule
import org/allbinary/graphics/j2me/workarea/WorkAreaDom as WorkAreaDomModule
export WorkAreaDomModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanel as WorkAreaJPanelModule
export WorkAreaJPanelModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent as MyCanvasEventModule
export MyCanvasEventModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventService as MyCanvasEventServiceModule
export MyCanvasEventServiceModule
import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventSource as MyCanvasEventSourceModule
export MyCanvasEventSourceModule
import org/allbinary/log/LOGGING as LOGGINGModule
export LOGGINGModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

var MyFrame_SAVE_PATHValue: string
var MyFrame_SAVE_PATHSet = false
var MyFrame_SAVE_PATHFailed = false
proc SAVE_PATH*(t: typedesc[MyFrame]): string =
    if not MyFrame_SAVE_PATHSet:
        MyFrame_SAVE_PATHSet = true
        try:
            MyFrame_SAVE_PATHValue = jstr(MyFrame.PATH) & jstr("/save")
        except JException:
            MyFrame_SAVE_PATHFailed = true
            raise
    elif MyFrame_SAVE_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyFrame")
    MyFrame_SAVE_PATHValue

var MyFrame_TEMPLATE_EXPORT_PATHValue: string
var MyFrame_TEMPLATE_EXPORT_PATHSet = false
var MyFrame_TEMPLATE_EXPORT_PATHFailed = false
proc TEMPLATE_EXPORT_PATH*(t: typedesc[MyFrame]): string =
    if not MyFrame_TEMPLATE_EXPORT_PATHSet:
        MyFrame_TEMPLATE_EXPORT_PATHSet = true
        try:
            MyFrame_TEMPLATE_EXPORT_PATHValue = jstr(MyFrame.PATH) & jstr("/templates/export")
        except JException:
            MyFrame_TEMPLATE_EXPORT_PATHFailed = true
            raise
    elif MyFrame_TEMPLATE_EXPORT_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyFrame")
    MyFrame_TEMPLATE_EXPORT_PATHValue

var MyFrame_statusJLabelValue: JLabel
var MyFrame_statusJLabelSet = false
var MyFrame_statusJLabelFailed = false
proc statusJLabel*(t: typedesc[MyFrame]): JLabel =
    if not MyFrame_statusJLabelSet:
        MyFrame_statusJLabelSet = true
        try:
            MyFrame_statusJLabelValue = nil
        except JException:
            MyFrame_statusJLabelFailed = true
            raise
    elif MyFrame_statusJLabelFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MyFrame")
    MyFrame_statusJLabelValue
proc `statusJLabel=`*(t: typedesc[MyFrame], value: JLabel) =
    MyFrame_statusJLabelSet = true
    MyFrame_statusJLabelValue = value


# Java field initializers run after the base initializer
proc initFieldsMyFrame(this: MyFrame) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.guiLog = GuiLog.getInstance()
    this.xslHelper = XslHelper.getInstance()
    this.JAVA_TEMPLATE = "svgExport.xsl"
    this.SAVEEXTENSION = ".gxml"
    this.JAVAEXTENSION = ".javax"
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initMyFrame*(this: MyFrame) =
        when declared(initJFrame): initJFrame(this)
        this.initFieldsMyFrame()
        this.initComponents()
        this.setSize(newDimension(550, 400))
        this.mainJPanel.setSize(newDimension(550, 400))
        this.jTabbedPane.setSize(newDimension(550, 400))
        this.fileJDialog = newFileJDialog()
        this.fileJDialog.addFinishedListener(this)
        this.rotateJDialog = newRotateJDialog(this, false)

proc newMyFrame*(): MyFrame =
    result = jnewNamed(MyFrame(), "org.allbinary.graphics.j2me.MyFrame")
    initMyFrame(result)

method initComponents*(this: MyFrame) =
        this.jToolBar1 = newJToolBar()
        this.jButton2 = newJButton()
        this.saveJButton = newJButton()
        this.jButton1 = newJButton()
        this.openJButton = newJButton()
        this.jButton3 = newJButton()
        this.jButton4 = newJButton()
        this.jButton41 = newJButton()
        this.jButton5 = newJButton()
        this.animateJButton = newJButton()
        this.playJButton = newJButton()
        this.stopJjButton = newJButton()
        this.jPanel1 = newJPanel()
        this.mainJPanel = newJPanel()
        this.jTabbedPane = newJTabbedPane()
        this.statusJPanel = newJPanel()
        MyFrame.statusJLabel = newJLabel()
        this.menuJMenuBar = newJMenuBar()
        this.fileJMenu = newJMenu()
        this.newJMenuItem = newJMenuItem()
        this.openJMenuItem = newJMenuItem()
        this.saveJMenuItem = newJMenuItem()
        this.saveAsJMenuItem = newJMenuItem()
        this.exportJMenuItem1 = newJMenuItem()
        this.exitJMenuItem = newJMenuItem()
        this.viewJMenu = newJMenu()
        this.zoomInJMenuItem = newJMenuItem()
        this.zoomOutJMenuItem = newJMenuItem()
        this.objectJMenu = newJMenu()
        this.explodeAllJMenuItem = newJMenuItem()
        this.frameJMenu = newJMenu()
        this.previousFrameJMenuItem = newJMenuItem()
        this.nextFrameJMenuItem = newJMenuItem()
        this.removeJMenuItem = newJMenuItem()
        this.copyJMenuItem1 = newJMenuItem()
        this.insertAfterJMenuItem = newJMenuItem()
        this.insertBeforeJMenuItem = newJMenuItem()
        this.generateJMenu = newJMenu()
        this.centerJMenuItem = newJMenuItem()
        this.autoDamageJMenuItem = newJMenuItem()
        this.autoExplodeJMenuItem = newJMenuItem()
        this.autoGrowJMenuItem = newJMenuItem()
        this.jMenuItem1 = newJMenuItem()
        this.autoRotateGenerationJMenuItem = newJMenuItem()
        this.autoSheildMenuItem = newJMenuItem()
        this.autoShrinkJMenuItem = newJMenuItem()
        this.jMenu1 = newJMenu()
        this.addWindowListener(newMyFrame_Anon_initComponents_1(this))
        this.jButton2.setText("New")
        this.jButton2.addActionListener(newMyFrame_Anon_initComponents_2(this))
        this.jToolBar1.add(this.jButton2)
        this.saveJButton.setText("Save")
        this.saveJButton.addActionListener(newMyFrame_Anon_initComponents_3(this))
        this.jToolBar1.add(this.saveJButton)
        this.jButton1.setText("Export")
        this.jButton1.addActionListener(newMyFrame_Anon_initComponents_4(this))
        this.jToolBar1.add(this.jButton1)
        this.openJButton.setText("Open")
        this.openJButton.addActionListener(newMyFrame_Anon_initComponents_5(this))
        this.jToolBar1.add(this.openJButton)
        this.jButton3.setText("Copy")
        this.jToolBar1.add(this.jButton3)
        this.jButton4.setText("Insert Before")
        this.jToolBar1.add(this.jButton4)
        this.jButton41.setText("Insert After")
        this.jToolBar1.add(this.jButton41)
        this.jButton5.setText("Delete")
        this.jToolBar1.add(this.jButton5)
        this.animateJButton.setText("AnimateEdit")
        this.jToolBar1.add(this.animateJButton)
        this.playJButton.setText("Play")
        this.playJButton.addMouseListener(newMyFrame_Anon_initComponents_6(this))
        this.jToolBar1.add(this.playJButton)
        this.stopJjButton.setText("Stop")
        this.stopJjButton.addMouseListener(newMyFrame_Anon_initComponents_7(this))
        this.jToolBar1.add(this.stopJjButton)
        this.getContentPane().add(this.jToolBar1, BorderLayout.NORTH)
        this.jPanel1.setLayout(newGridLayout(1, 0))
        this.mainJPanel.setLayout(newGridLayout(1, 0))
        this.jTabbedPane.setMinimumSize(newDimension(550, 400))
        this.jTabbedPane.addChangeListener(newMyFrame_Anon_initComponents_8(this))
        this.mainJPanel.add(this.jTabbedPane)
        this.jPanel1.add(this.mainJPanel)
        this.getContentPane().add(this.jPanel1, BorderLayout.CENTER)
        this.statusJPanel.setLayout(newGridLayout(1, 0))
        MyFrame.statusJLabel.setText("Status Bar")
        this.statusJPanel.add(MyFrame.statusJLabel)
        this.getContentPane().add(this.statusJPanel, BorderLayout.SOUTH)
        this.fileJMenu.setText("File")
        this.fileJMenu.addActionListener(newMyFrame_Anon_initComponents_9(this))
        this.newJMenuItem.setText("New")
        this.newJMenuItem.addActionListener(newMyFrame_Anon_initComponents_10(this))
        this.fileJMenu.add(this.newJMenuItem)
        this.openJMenuItem.setText("Open")
        this.openJMenuItem.addActionListener(newMyFrame_Anon_initComponents_11(this))
        this.fileJMenu.add(this.openJMenuItem)
        this.saveJMenuItem.setText("Save")
        this.saveJMenuItem.addMouseListener(newMyFrame_Anon_initComponents_12(this))
        this.fileJMenu.add(this.saveJMenuItem)
        this.saveAsJMenuItem.setText("SaveAs")
        this.fileJMenu.add(this.saveAsJMenuItem)
        this.exportJMenuItem1.setText("Export")
        this.exportJMenuItem1.addActionListener(newMyFrame_Anon_initComponents_13(this))
        this.fileJMenu.add(this.exportJMenuItem1)
        this.exitJMenuItem.setText("Exit")
        this.exitJMenuItem.addActionListener(newMyFrame_Anon_initComponents_14(this))
        this.fileJMenu.add(this.exitJMenuItem)
        this.menuJMenuBar.add(this.fileJMenu)
        this.viewJMenu.setText("View")
        this.zoomInJMenuItem.setText("Zoom In")
        this.zoomInJMenuItem.addMouseListener(newMyFrame_Anon_initComponents_15(this))
        this.viewJMenu.add(this.zoomInJMenuItem)
        this.zoomOutJMenuItem.setText("Zoom Out")
        this.zoomOutJMenuItem.addMouseListener(newMyFrame_Anon_initComponents_16(this))
        this.viewJMenu.add(this.zoomOutJMenuItem)
        this.menuJMenuBar.add(this.viewJMenu)
        this.objectJMenu.setText("Objects")
        this.explodeAllJMenuItem.setText("Explode All")
        this.explodeAllJMenuItem.addMouseListener(newMyFrame_Anon_initComponents_17(this))
        this.objectJMenu.add(this.explodeAllJMenuItem)
        this.menuJMenuBar.add(this.objectJMenu)
        this.frameJMenu.setText("Frame")
        this.frameJMenu.addActionListener(newMyFrame_Anon_initComponents_18(this))
        this.previousFrameJMenuItem.setText("Previous")
        this.frameJMenu.add(this.previousFrameJMenuItem)
        this.nextFrameJMenuItem.setText(CommonLabels.getInstance().NEXT)
        this.frameJMenu.add(this.nextFrameJMenuItem)
        this.removeJMenuItem.setText("Remove")
        this.frameJMenu.add(this.removeJMenuItem)
        this.copyJMenuItem1.setText("Copy")
        this.frameJMenu.add(this.copyJMenuItem1)
        this.insertAfterJMenuItem.setText("Ins After")
        this.frameJMenu.add(this.insertAfterJMenuItem)
        this.insertBeforeJMenuItem.setText("Ins Before")
        this.frameJMenu.add(this.insertBeforeJMenuItem)
        this.menuJMenuBar.add(this.frameJMenu)
        this.generateJMenu.setText("Generate")
        this.centerJMenuItem.setText("Center")
        this.centerJMenuItem.addActionListener(newMyFrame_Anon_initComponents_19(this))
        this.generateJMenu.add(this.centerJMenuItem)
        this.autoDamageJMenuItem.setText("Damage")
        this.generateJMenu.add(this.autoDamageJMenuItem)
        this.autoExplodeJMenuItem.setText("Explode")
        this.autoExplodeJMenuItem.addMouseListener(newMyFrame_Anon_initComponents_20(this))
        this.generateJMenu.add(this.autoExplodeJMenuItem)
        this.autoGrowJMenuItem.setText("Grow")
        this.generateJMenu.add(this.autoGrowJMenuItem)
        this.jMenuItem1.setText("Mirror")
        this.jMenuItem1.addActionListener(newMyFrame_Anon_initComponents_21(this))
        this.generateJMenu.add(this.jMenuItem1)
        this.autoRotateGenerationJMenuItem.setText("Rotate")
        this.autoRotateGenerationJMenuItem.addMouseListener(newMyFrame_Anon_initComponents_22(this))
        this.generateJMenu.add(this.autoRotateGenerationJMenuItem)
        this.autoSheildMenuItem.setText("Shield")
        this.generateJMenu.add(this.autoSheildMenuItem)
        this.autoShrinkJMenuItem.setText("Shrink")
        this.generateJMenu.add(this.autoShrinkJMenuItem)
        this.menuJMenuBar.add(this.generateJMenu)
        this.jMenu1.setText("Help")
        this.menuJMenuBar.add(this.jMenu1)
        this.setJMenuBar(this.menuJMenuBar)
        this.pack()

method explodeAllJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent) =
        try:
            MyCanvasEventService.fire(newMyCanvasEvent(JObject(JObject(newMyCanvasEventSource(MyCanvasEventService.EXPLODE, nil)))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "explodeAllJMenuItemMousePressed", e)

method autoExplodeJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent) =
        try:
            MyCanvasEventService.fire(newMyCanvasEvent(JObject(JObject(newMyCanvasEventSource(MyCanvasEventService.AUTOEXPLODE, nil)))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "autoExplodeJMenuItemMousePressed", e)

method stopJjButtonMousePressed*(this: MyFrame, evt: MouseEvent) =
        this.getSelectedWorkArea().stop()

method playJButtonMousePressed*(this: MyFrame, evt: MouseEvent) =
        this.getSelectedWorkArea().play()

method autoRotateGenerationJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent) =
        this.rotateJDialog.setVisible(true)

method zoomOutJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent) =
        this.getSelectedWorkArea().changeZoom(-1)

method zoomInJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent) =
        this.getSelectedWorkArea().changeZoom(1)

method openJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent) =
        this.openGraphics()

method exportJMenuItem1ActionPerformed*(this: MyFrame, evt: ActionEvent) =
        this.`export`()

method saveJMenuItemMousePressed*(this: MyFrame, evt: MouseEvent) =
        this.save()

method jTabbedPaneStateChanged*(this: MyFrame, evt: ChangeEvent) =
        this.updateSelectedWorkArea()

method frameJMenuActionPerformed*(this: MyFrame, evt: ActionEvent) =
        discard

method exitJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent) =
        System.exit(0)

method newJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent) =
        this.newGraphics()

method fileJMenuActionPerformed*(this: MyFrame, evt: ActionEvent) =
        discard

method exitForm*(this: MyFrame, evt: WindowEvent) =
        System.exit(0)

method openJButtonActionPerformed*(this: MyFrame, evt: ActionEvent) =
        this.openGraphics()

method jButton2ActionPerformed*(this: MyFrame, evt: ActionEvent) =
        this.newGraphics()

method centerJMenuItemActionPerformed*(this: MyFrame, evt: ActionEvent) =
        try:
            MyCanvasEventService.fire(newMyCanvasEvent(JObject(JObject(newMyCanvasEventSource(MyCanvasEventService.CENTER, nil)))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e)

method saveJButtonActionPerformed*(this: MyFrame, evt: ActionEvent) =
        this.save()

method jButton1ActionPerformed*(this: MyFrame, evt: ActionEvent) =
        this.`export`()

method jMenuItem1ActionPerformed*(this: MyFrame, evt: ActionEvent) =
        try:
            this.getSelectedWorkArea().autoMirror()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e)

method onFiles*(this: MyFrame, files: JArray[JFile]) =
        try:
            this.logUtil.putF(jstr("Reading: ") & jstr(files), this, "onFiles")
            block:
                var index: int32 = 0
                while index < files.length:
                    defer: index = index +% 1
                    var document: Document = DomHelper.getInstance().createDocument(files[index])
                    var workAreaJPanel: WorkAreaJPanel = newWorkAreaJPanel(newWorkAreaDom(document), this.getSize())
                    workAreaJPanel.setLayout(newGridLayout(1, 1))
                    this.add(WorkAreaJPanelInterface(JObject(workAreaJPanel)))
            this.fileJDialog.setVisible(false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onFiles", e)

method newGraphics*(this: MyFrame) =
        try:
            var newName: string = jstr("graphic") & jstr(MyFrame.numberOfWorkAreas)
            var dim: Dimension = this.getSize()
            var newDialog: NewWorkAreaJDialog = newNewWorkAreaJDialog(this, false, dim, newName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.MENUEVENT):
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "newJMenuItemActionPerformed", e)

method openGraphics*(this: MyFrame) =
        try:
            this.logUtil.putF("Starting", this, "openImageJMenuItemActionPerformed")
            this.fileJDialog.setVisible(true)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.MENUEVENT):
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "open", e)

method `export`*(this: MyFrame) =
        try:
            var workAreaJPanel: WorkAreaJPanelInterface = WorkAreaJPanelInterface(JObject(this.jTabbedPane.getSelectedComponent()))
            var file: JFile = newJFile(jstr(jstr(jstr(MyFrame.SAVE_PATH) & jstr("/")) & jstr(workAreaJPanel.getName())) & jstr(this.JAVAEXTENSION))
            var document: Document = workAreaJPanel.toDocument()
            this.logUtil.putF(jstr("Export: ") & jstr(DomHelper.getInstance().toString(document)), this, "exportJMenuItem1ActionPerformed")
            this.xslHelper.`export`(file, jstr(jstr(MyFrame.TEMPLATE_EXPORT_PATH) & jstr("/")) & jstr(this.JAVA_TEMPLATE), document)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.MENUEVENT):
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "export", e)

method save*(this: MyFrame) =
        try:
            var workAreaJPanel: WorkAreaJPanelInterface = WorkAreaJPanelInterface(JObject(this.jTabbedPane.getSelectedComponent()))
            DomHelper.getInstance().save(newJFile(jstr(jstr(jstr(MyFrame.SAVE_PATH) & jstr("/")) & jstr(workAreaJPanel.getName())) & jstr(this.SAVEEXTENSION)), workAreaJPanel.toDocument())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.MENUEVENT):
                this.guiLog.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e)

method onHashMap*(this: MyFrame, hashMap: HashMap) =
        var angleIncrementInteger: int32 = jUnboxInteger(hashMap.get(jValueOfInt(0)))
        var totalRotationInteger: int32 = jUnboxInteger(hashMap.get(jValueOfInt(1)))
        this.getSelectedWorkArea().autoRotate(angleIncrementInteger.intValue(), totalRotationInteger.intValue())

method getSelectedWorkArea*(this: MyFrame): WorkAreaJPanelInterface {.discardable.} =
        return WorkAreaJPanelInterface(JObject(this.jTabbedPane.getSelectedComponent()))

method updateSelectedWorkArea*(this: MyFrame) =
        var numberOfTabs: int32 = this.jTabbedPane.getTabCount()
        block:
            var index: int32 = 0
            while index < numberOfTabs:
                defer: index = index +% 1
                var workAreaJPanel: WorkAreaJPanelInterface = WorkAreaJPanelInterface(JObject(this.jTabbedPane.getComponentAt(index)))
                workAreaJPanel.deselect()
        var workAreaJPanel: WorkAreaJPanelInterface = WorkAreaJPanelInterface(JObject(this.jTabbedPane.getSelectedComponent()))
        if (not jIsNil(workAreaJPanel)):
            workAreaJPanel.select()

method add*(this: MyFrame, newCanvasInterface: WorkAreaJPanelInterface) =
        try:
            MyFrame.numberOfWorkAreas = MyFrame.numberOfWorkAreas +% 1
            if MyFrame.numberOfWorkAreas == MyFrame.MAXWORKAREAS:
                raise newJException("Exception", "")
            this.jTabbedPane.addTab(newCanvasInterface.getName(), JPanel(JObject(newCanvasInterface)))
            this.jTabbedPane.setSelectedComponent(JPanel(JObject(newCanvasInterface)))
            var animationThread: JThread = newJThread(Runnable(JObject(newCanvasInterface)))
            animationThread.start()
            this.updateSelectedWorkArea()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.GRAPHICSCREATION):
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "addNewCanvas", e)

method keyPressed*(this: MyFrame, keyEvent: KeyEvent) =
        this.getSelectedWorkArea().keyPressed(keyEvent)

method keyReleased*(this: MyFrame, keyEvent: KeyEvent) =
        discard

method keyTyped*(this: MyFrame, keyEvent: KeyEvent) =
        discard

proc main*(t: typedesc[MyFrame], args: JArray[string]) =
        try:
            AngleFactory.getInstance()
            SmallIntegerSingletonFactory.getInstance().init()
            newMyFrame().show()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let logUtil: LogUtil = LogUtil.getInstance()
            logUtil.put(CommonStrings.getInstance().EXCEPTION, nil, "main", e)

when defined(jStaticCheck):
    proc jStaticCheckMyFrame() {.used.} =
        MyFrame.main(default(JArray[string]))
        discard MyFrame.SAVE_PATH
        discard MyFrame.TEMPLATE_EXPORT_PATH
        discard MyFrame.statusJLabel


when defined(jClinits):
    proc jclinitMyFrame*() =
        discard MyFrame.SAVE_PATH
        discard MyFrame.TEMPLATE_EXPORT_PATH
        discard MyFrame.statusJLabel


when declared(newMyFrameHook0):
    newMyFrameHook0 = proc (): JFrame = newMyFrame()

