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
# package org.allbinary.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Short as ShortModule
export ShortModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/ClassLoader as ClassLoaderModule
import java/net/URI as URIModule
export URIModule
import java/net/URL as URLModule
export URLModule
import java/awt/Desktop as DesktopModule
export DesktopModule
import java/util/List as ListModule
export ListModule
import bundle/input/automation/InputAutomationBundleActivatorListenerInterface as InputAutomationBundleActivatorListenerInterfaceModule
export InputAutomationBundleActivatorListenerInterfaceModule
import bundle/input/automation/module/configuration/InputAutomationConfigurationModuleChangeListener as InputAutomationConfigurationModuleChangeListenerModule
export InputAutomationConfigurationModuleChangeListenerModule
import bundle/input/automation/robot/InputAutomationRobotChangeListener as InputAutomationRobotChangeListenerModule
export InputAutomationRobotChangeListenerModule
import org/allbinary/input/automation/configuration/InputAutomationConfigurationModuleChangeEvent as InputAutomationConfigurationModuleChangeEventModule
export InputAutomationConfigurationModuleChangeEventModule
import org/allbinary/input/automation/module/InputAutomationModuleFactoryFactory as InputAutomationModuleFactoryFactoryModule
export InputAutomationModuleFactoryFactoryModule
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfigurations as InputAutomationModuleConfigurationsModule
export InputAutomationModuleConfigurationsModule
import org/allbinary/input/automation/robot/osgi/InputAutomationRobotChangeEvent as InputAutomationRobotChangeEventModule
export InputAutomationRobotChangeEventModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/EventQueue as EventQueueModule
export EventQueueModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import java/awt/event/FocusAdapter as FocusAdapterModule
export FocusAdapterModule
import java/awt/event/FocusEvent as FocusEventModule
export FocusEventModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import java/awt/event/WindowFocusListener as WindowFocusListenerModule
export WindowFocusListenerModule
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_1 as InputAutomationJFrame_Anon_initComponents_1Module
export InputAutomationJFrame_Anon_initComponents_1Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_2 as InputAutomationJFrame_Anon_initComponents_2Module
export InputAutomationJFrame_Anon_initComponents_2Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_3 as InputAutomationJFrame_Anon_initComponents_3Module
export InputAutomationJFrame_Anon_initComponents_3Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_4 as InputAutomationJFrame_Anon_initComponents_4Module
export InputAutomationJFrame_Anon_initComponents_4Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_5 as InputAutomationJFrame_Anon_initComponents_5Module
export InputAutomationJFrame_Anon_initComponents_5Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_6 as InputAutomationJFrame_Anon_initComponents_6Module
export InputAutomationJFrame_Anon_initComponents_6Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_7 as InputAutomationJFrame_Anon_initComponents_7Module
export InputAutomationJFrame_Anon_initComponents_7Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_8 as InputAutomationJFrame_Anon_initComponents_8Module
export InputAutomationJFrame_Anon_initComponents_8Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_9 as InputAutomationJFrame_Anon_initComponents_9Module
export InputAutomationJFrame_Anon_initComponents_9Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_10 as InputAutomationJFrame_Anon_initComponents_10Module
export InputAutomationJFrame_Anon_initComponents_10Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_11 as InputAutomationJFrame_Anon_initComponents_11Module
export InputAutomationJFrame_Anon_initComponents_11Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_initComponents_12 as InputAutomationJFrame_Anon_initComponents_12Module
export InputAutomationJFrame_Anon_initComponents_12Module
import org/allbinary/input/automation/InputAutomationJFrame_Anon_create_1 as InputAutomationJFrame_Anon_create_1Module
export InputAutomationJFrame_Anon_create_1Module

type
    InputAutomationJFrame* = ref object of JFrame
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        inputAutomationModuleConfigurations*: InputAutomationModuleConfigurations
        inputAutomationModuleFactory*: InputAutomationModuleFactoryFactory
        inputAutomationModuleInterface*: InputAutomationModuleFactoryInterface
        runnableInterface*: RunnableInterface
        thread*: JThread
        helpSet*: HelpSet
        uri*: URI
        aboutJMenuItem*: JMenuItem
        automationModuleConfigurationJPanel*: JPanel
        gameRobotJTabbedPane*: JTabbedPane
        helpJMenuItem*: JMenuItem
        inputAutomationModuleJList*: JList
        inputAutomationModuleJPanel*: JPanel
        jScrollPane1*: JScrollPane
        mainJMenuBar*: JMenuBar
        modulesJMenuItem*: JMenuItem
        noModuleSelectedJDialog*: JDialog
        noModuleSelectedJLabel*: JLabel
        optionsJMenu*: JMenu
        processingJMenu*: JMenu
        startJMenuItem*: JMenuItem
        stopJMenuItem*: JMenuItem
        stopOnFocusJCheckBoxMenuItem*: JCheckBoxMenuItem
        subscriptionJMenuItem*: JMenuItem
        toolsJMenu*: JMenu
        updatesJMenuItem*: JMenuItem

converter jAsInputAutomationConfigurationModuleChangeListener*(value: InputAutomationJFrame): InputAutomationConfigurationModuleChangeListener = cast[InputAutomationConfigurationModuleChangeListener](value)
converter jAsInputAutomationRobotChangeListener*(value: InputAutomationJFrame): InputAutomationRobotChangeListener = cast[InputAutomationRobotChangeListener](value)
converter jAsHelpSetListener*(value: InputAutomationJFrame): HelpSetListener = cast[HelpSetListener](value)
proc newInputAutomationJFrame*(): InputAutomationJFrame
proc initInputAutomationJFrame*(this: InputAutomationJFrame)
method helpSetAdded*(this: InputAutomationJFrame, helpSetEvent: HelpSetEvent)
method helpSetRemoved*(this: InputAutomationJFrame, helpSetEvent: HelpSetEvent)
method init*(this: InputAutomationJFrame)
method initComponents*(this: InputAutomationJFrame)
method subscriptionJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method updatesJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method aboutJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method modulesJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method helpJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method stopOnFocusJCheckBoxMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method optionsJMenuActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method formWindowLostFocus*(this: InputAutomationJFrame, evt: WindowEvent)
method formWindowGainedFocus*(this: InputAutomationJFrame, evt: WindowEvent)
method formFocusLost*(this: InputAutomationJFrame, evt: FocusEvent)
method formFocusGained*(this: InputAutomationJFrame, evt: FocusEvent)
method inputAutomationModuleJListValueChanged*(this: InputAutomationJFrame, evt: ListSelectionEvent)
method stopJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
method startJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent)
proc getInstance*(t: typedesc[InputAutomationJFrame]): InputAutomationJFrame {.discardable.}
proc destroy*(t: typedesc[InputAutomationJFrame])
proc create*(t: typedesc[InputAutomationJFrame], inputAutomationBundleActivatorListenerInterface: InputAutomationBundleActivatorListenerInterface)
proc main*(t: typedesc[InputAutomationJFrame], args: JArray[string])
method getAutomationModuleConfigurationJPanel*(this: InputAutomationJFrame): JPanel {.discardable.}
method setAutomationModuleConfigurationJPanel*(this: InputAutomationJFrame, automationModuleConfigurationJPanel: JPanel)
method onAdd*(this: InputAutomationJFrame, inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent)
method onRemove*(this: InputAutomationJFrame, inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent)
method onAdd*(this: InputAutomationJFrame, inputAutomationConfigurationChangeEvent: InputAutomationConfigurationModuleChangeEvent)
method onRemove*(this: InputAutomationJFrame, inputAutomationConfigurationChangeEvent: InputAutomationConfigurationModuleChangeEvent)

import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/globals/AppUrlGlobals as AppUrlGlobalsModule
export AppUrlGlobalsModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/gui/dialog/BasicTextJDialog as BasicTextJDialogModule
export BasicTextJDialogModule
import org/allbinary/gui/swing/workers/JListSwingWorker as JListSwingWorkerModule
export JListSwingWorkerModule
import org/allbinary/input/automation/configuration/InputAutomationConfiguration as InputAutomationConfigurationModule
export InputAutomationConfigurationModule
import org/allbinary/input/automation/configuration/InputAutomationConfigurationFactory as InputAutomationConfigurationFactoryModule
export InputAutomationConfigurationFactoryModule
import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration as InputAutomationModuleConfigurationModule
export InputAutomationModuleConfigurationModule
import org/allbinary/input/automation/osgi/DesktopBundle as DesktopBundleModule
export DesktopBundleModule
import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/java/help/JavaHelpUtil as JavaHelpUtilModule
export JavaHelpUtilModule
import org/allbinary/logic/system/loader/WebappClassLoaderInfo as WebappClassLoaderInfoModule
export WebappClassLoaderInfoModule
import org/allbinary/logic/system/security/licensing/InputAutomationClientInformationFactory as InputAutomationClientInformationFactoryModule
export InputAutomationClientInformationFactoryModule

var InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticValue: InputAutomationJFrame
var InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticSet = false
var InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticFailed = false
proc INPUTAUTOMATION_JFRAMEStatic*(t: typedesc[InputAutomationJFrame]): InputAutomationJFrame =
    if not InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticSet:
        InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticSet = true
        try:
            InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticValue = nil
        except JException:
            InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticFailed = true
            raise
    elif InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationJFrame")
    InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticValue
proc `INPUTAUTOMATION_JFRAMEStatic=`*(t: typedesc[InputAutomationJFrame], value: InputAutomationJFrame) =
    InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticSet = true
    InputAutomationJFrame_INPUTAUTOMATION_JFRAMEStaticValue = value


# Java field initializers run after the base initializer
proc initFieldsInputAutomationJFrame(this: InputAutomationJFrame) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.inputAutomationModuleConfigurations = newInputAutomationModuleConfigurations()
    
    
    
    
    
    this.uri = newURI("http://geocities.com/allbinary/")
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initInputAutomationJFrame*(this: InputAutomationJFrame) =
        when declared(initJFrame): initJFrame(this)
        this.initFieldsInputAutomationJFrame()
        this.initComponents()
        var url: URL = jClassName(this).getResource("/help/Help.hs")
        this.logUtil.putF(jstr("URL: ") & jstr(url), this, this.commonStrings.CONSTRUCTOR)
        this.helpSet = JavaHelpUtil.getInstance().getHelpSet(url)
        url = jClassName(this).getResource("/resources/allbinaryicon8bit.jpg")
        let imageIcon: ImageIcon = newImageIcon(url)
        this.setIconImage(imageIcon.getImage())
        this.init()

proc newInputAutomationJFrame*(): InputAutomationJFrame =
    result = jnewNamed(InputAutomationJFrame(), "org.allbinary.input.automation.InputAutomationJFrame")
    initInputAutomationJFrame(result)

method helpSetAdded*(this: InputAutomationJFrame, helpSetEvent: HelpSetEvent) =
        this.helpSet.add(helpSetEvent.getHelpSet())

method helpSetRemoved*(this: InputAutomationJFrame, helpSetEvent: HelpSetEvent) =
        this.helpSet.remove(helpSetEvent.getHelpSet())

method init*(this: InputAutomationJFrame) =
        let inputAutomationConfigurationFactory: InputAutomationConfigurationFactory = InputAutomationConfigurationFactory.getInstance()
        inputAutomationConfigurationFactory.init(InputAutomationClientInformationFactory.getInstance())
        let inputAutomationModuleConfigurationList: List = inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList()
        if (jIsNil(inputAutomationModuleConfigurationList)):
            discard
        else:
            this.inputAutomationModuleConfigurations = newInputAutomationModuleConfigurations(inputAutomationModuleConfigurationList)
        this.inputAutomationModuleFactory = newInputAutomationModuleFactoryFactory(this.inputAutomationModuleConfigurations, this)
        (newJListSwingWorker(this.inputAutomationModuleJList, this.inputAutomationModuleFactory.getListModel())).execute()
        this.gameRobotJTabbedPane.setEnabledAt(1, false)
        this.gameRobotJTabbedPane.setSelectedIndex(0)

method initComponents*(this: InputAutomationJFrame) =
        this.noModuleSelectedJDialog = newJDialog()
        this.noModuleSelectedJLabel = newJLabel()
        this.gameRobotJTabbedPane = newJTabbedPane()
        this.inputAutomationModuleJPanel = newJPanel()
        this.jScrollPane1 = newJScrollPane()
        this.inputAutomationModuleJList = newJList()
        this.automationModuleConfigurationJPanel = newJPanel()
        this.mainJMenuBar = newJMenuBar()
        this.processingJMenu = newJMenu()
        this.startJMenuItem = newJMenuItem()
        this.stopJMenuItem = newJMenuItem()
        this.optionsJMenu = newJMenu()
        this.stopOnFocusJCheckBoxMenuItem = newJCheckBoxMenuItem()
        this.toolsJMenu = newJMenu()
        this.helpJMenuItem = newJMenuItem()
        this.updatesJMenuItem = newJMenuItem()
        this.subscriptionJMenuItem = newJMenuItem()
        this.modulesJMenuItem = newJMenuItem()
        this.aboutJMenuItem = newJMenuItem()
        this.noModuleSelectedJDialog.setMinimumSize(newDimension(200, 100))
        this.noModuleSelectedJLabel.setText("Please Select A Module")
        var noModuleSelectedJDialogLayout: GroupLayout = newGroupLayout(this.noModuleSelectedJDialog.getContentPane())
        this.noModuleSelectedJDialog.getContentPane().setLayout(noModuleSelectedJDialogLayout)
        noModuleSelectedJDialogLayout.setHorizontalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(noModuleSelectedJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.noModuleSelectedJLabel).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        noModuleSelectedJDialogLayout.setVerticalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.noModuleSelectedJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 48, Short.MAX_VALUE))
        this.setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE)
        this.setMinimumSize(newDimension(325, 215))
        this.setResizable(false)
        this.addWindowFocusListener(newInputAutomationJFrame_Anon_initComponents_1(this))
        this.addFocusListener(newInputAutomationJFrame_Anon_initComponents_2(this))
        this.gameRobotJTabbedPane.setMinimumSize(newDimension(320, 200))
        this.inputAutomationModuleJList.setMinimumSize(newDimension(200, 0))
        this.inputAutomationModuleJList.addListSelectionListener(newInputAutomationJFrame_Anon_initComponents_3(this))
        this.jScrollPane1.setViewportView(this.inputAutomationModuleJList)
        var inputAutomationModuleJPanelLayout: GroupLayout = newGroupLayout(this.inputAutomationModuleJPanel)
        this.inputAutomationModuleJPanel.setLayout(inputAutomationModuleJPanelLayout)
        inputAutomationModuleJPanelLayout.setHorizontalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout.PREFERRED_SIZE, 199, GroupLayout.PREFERRED_SIZE).addContainerGap(367, Short.MAX_VALUE)))
        inputAutomationModuleJPanelLayout.setVerticalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout.PREFERRED_SIZE, 330, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        this.gameRobotJTabbedPane.addTab("Modules", this.inputAutomationModuleJPanel)
        var automationModuleConfigurationJPanelLayout: GroupLayout = newGroupLayout(this.automationModuleConfigurationJPanel)
        this.automationModuleConfigurationJPanel.setLayout(automationModuleConfigurationJPanelLayout)
        automationModuleConfigurationJPanelLayout.setHorizontalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 566, Short.MAX_VALUE))
        automationModuleConfigurationJPanelLayout.setVerticalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 334, Short.MAX_VALUE))
        this.gameRobotJTabbedPane.addTab("Configuration", this.automationModuleConfigurationJPanel)
        this.processingJMenu.setText("Processing")
        this.processingJMenu.setToolTipText("Set module processing state")
        this.startJMenuItem.setText(this.commonStrings.START)
        this.startJMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_4(this))
        this.processingJMenu.add(this.startJMenuItem)
        this.stopJMenuItem.setText("Stop")
        this.stopJMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_5(this))
        this.processingJMenu.add(this.stopJMenuItem)
        this.mainJMenuBar.add(this.processingJMenu)
        this.optionsJMenu.setText("Options")
        this.optionsJMenu.addActionListener(newInputAutomationJFrame_Anon_initComponents_6(this))
        this.stopOnFocusJCheckBoxMenuItem.setSelected(true)
        this.stopOnFocusJCheckBoxMenuItem.setEnabled(false)
        this.stopOnFocusJCheckBoxMenuItem.setLabel("Stop Module On Focus")
        this.stopOnFocusJCheckBoxMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_7(this))
        this.optionsJMenu.add(this.stopOnFocusJCheckBoxMenuItem)
        this.mainJMenuBar.add(this.optionsJMenu)
        this.toolsJMenu.setText("Help")
        this.helpJMenuItem.setText("Help")
        this.helpJMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_8(this))
        this.toolsJMenu.add(this.helpJMenuItem)
        this.updatesJMenuItem.setText("Updates")
        this.updatesJMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_9(this))
        this.toolsJMenu.add(this.updatesJMenuItem)
        this.subscriptionJMenuItem.setText("Subscription")
        this.subscriptionJMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_10(this))
        this.toolsJMenu.add(this.subscriptionJMenuItem)
        this.modulesJMenuItem.setText("Module Manager")
        this.modulesJMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_11(this))
        this.toolsJMenu.add(this.modulesJMenuItem)
        this.aboutJMenuItem.setText("About")
        this.aboutJMenuItem.addActionListener(newInputAutomationJFrame_Anon_initComponents_12(this))
        this.toolsJMenu.add(this.aboutJMenuItem)
        this.mainJMenuBar.add(this.toolsJMenu)
        this.setJMenuBar(this.mainJMenuBar)
        var layout: GroupLayout = newGroupLayout(this.getContentPane())
        this.getContentPane().setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 571, Short.MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 359, Short.MAX_VALUE))
        this.pack()

method subscriptionJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        try:
            Desktop.getDesktop().browse(this.uri)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "subscriptionJMenuItemActionPerformed", e)

method updatesJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        try:
            Desktop.getDesktop().browse(this.uri)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updatesJMenuItemActionPerformed", e)

method aboutJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        var textJDialog: JDialog = newBasicTextJDialog("Copyright (c) 2002-2007 AllBinary")
        textJDialog.setVisible(true)
        textJDialog.setLocationRelativeTo(this)

method modulesJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        try:
            newDesktopBundle().start()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "modulesJMenuItemActionPerformed", e)

method helpJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        JavaHelpUtil.getInstance().show(this.helpSet)

method stopOnFocusJCheckBoxMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        discard

method optionsJMenuActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        discard

method formWindowLostFocus*(this: InputAutomationJFrame, evt: WindowEvent) =
        this.logUtil.putF("Nothing", this, "focusLost")

method formWindowGainedFocus*(this: InputAutomationJFrame, evt: WindowEvent) =
        if this.stopOnFocusJCheckBoxMenuItem.isSelected():
            this.logUtil.putF("Stopping", this, "focusGained")
            if (not jIsNil(this.runnableInterface)):
                this.runnableInterface.setRunning(false)

method formFocusLost*(this: InputAutomationJFrame, evt: FocusEvent) =
        discard

method formFocusGained*(this: InputAutomationJFrame, evt: FocusEvent) =
        discard

method inputAutomationModuleJListValueChanged*(this: InputAutomationJFrame, evt: ListSelectionEvent) =
        try:
            var gameAutomationRobotModuleNameString: string = jCastString(this.inputAutomationModuleJList.getSelectedValue())
            if (not jIsNil(gameAutomationRobotModuleNameString)):
                this.inputAutomationModuleInterface = this.inputAutomationModuleFactory.getInstance(gameAutomationRobotModuleNameString)
                this.getAutomationModuleConfigurationJPanel().removeAll()
                var layout: GroupLayout = GroupLayout(JObject(this.getAutomationModuleConfigurationJPanel().getLayout()))
                layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
                layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, Short.MAX_VALUE).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
                this.gameRobotJTabbedPane.setEnabledAt(1, true)
                this.logUtil.putF(jstr(jstr("Setting Module: ") & jstr(gameAutomationRobotModuleNameString)) & jstr(" and Configuration JPanel"), this, "gameAutomationRobotModuleJListValueChanged")
                discard
            else:
                this.logUtil.putF("Module name was null", this, "gameAutomationRobotModuleJListValueChanged")
                this.gameRobotJTabbedPane.setEnabledAt(1, false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "gameAutomationRobotModuleJListValueChanged", e)

method stopJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        if (not jIsNil(this.runnableInterface)):
            this.runnableInterface.setRunning(false)
            discard
        else:
            this.noModuleSelectedJDialog.setVisible(true)
            this.noModuleSelectedJDialog.setLocationRelativeTo(this)

method startJMenuItemActionPerformed*(this: InputAutomationJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "startJMenuItemActionPerformed")
            if (not jIsNil(this.inputAutomationModuleInterface)):
                this.runnableInterface = this.inputAutomationModuleInterface.getInstance()
                if (not jIsNil(this.runnableInterface)):
                    this.thread = newJThread(this.runnableInterface)
                    this.thread.setPriority(JThread.MIN_PRIORITY +% 1)
                    this.thread.start()
                    discard
                else:
                    this.logUtil.putF("Runnnable was null", this, "startJMenuItemActionPerformed")
                    this.noModuleSelectedJDialog.setVisible(true)
                    this.noModuleSelectedJDialog.setLocationRelativeTo(this)
            else:
                this.logUtil.putF("InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed")
                this.noModuleSelectedJDialog.setVisible(true)
                this.noModuleSelectedJDialog.setLocationRelativeTo(this)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "startJMenuItemActionPerformed", e)

proc getInstance*(t: typedesc[InputAutomationJFrame]): InputAutomationJFrame {.discardable.} =
        return InputAutomationJFrame.INPUTAUTOMATION_JFRAMEStatic

proc destroy*(t: typedesc[InputAutomationJFrame]) =
        InputAutomationJFrame.INPUTAUTOMATION_JFRAMEStatic.setVisible(false)

proc create*(t: typedesc[InputAutomationJFrame], inputAutomationBundleActivatorListenerInterface: InputAutomationBundleActivatorListenerInterface) =
        LogConfigTypeFactory.getInstance()
        let appUrlGlobals: AppUrlGlobals = newAppUrlGlobals()
        appUrlGlobals.setWebappPath("G:/mnt/bc/mydev/work_automation/automation/run/")
        URLGLOBALS.init(appUrlGlobals)
        WebappClassLoaderInfo.setLoader(jClassName(appUrlGlobals).getClassLoader())
        EventQueue.invokeLater(newInputAutomationJFrame_Anon_create_1(inputAutomationBundleActivatorListenerInterface))

proc main*(t: typedesc[InputAutomationJFrame], args: JArray[string]) =
        InputAutomationJFrame.create(nil)

method getAutomationModuleConfigurationJPanel*(this: InputAutomationJFrame): JPanel {.discardable.} =
        return this.automationModuleConfigurationJPanel

method setAutomationModuleConfigurationJPanel*(this: InputAutomationJFrame, automationModuleConfigurationJPanel: JPanel) =
        this.automationModuleConfigurationJPanel = automationModuleConfigurationJPanel

method onAdd*(this: InputAutomationJFrame, inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "onAdd")
            InputRobotFactory.getInstance().add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onAdd", e)

method onRemove*(this: InputAutomationJFrame, inputAutomationRobotChangeEvent: InputAutomationRobotChangeEvent) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "onRemove")
            InputRobotFactory.getInstance().add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onRemove", e)

method onAdd*(this: InputAutomationJFrame, inputAutomationConfigurationChangeEvent: InputAutomationConfigurationModuleChangeEvent) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "onAdd")
            this.inputAutomationModuleConfigurations.add(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration())
            this.init()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onAdd", e)

method onRemove*(this: InputAutomationJFrame, inputAutomationConfigurationChangeEvent: InputAutomationConfigurationModuleChangeEvent) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "onRemove")
            let inputAutomationConfiguration: InputAutomationConfiguration = InputAutomationConfigurationFactory.getInstance().inputAutomationConfiguration
            let inputAutomationModuleConfigurationList: List = inputAutomationConfiguration.getInputAutomationModuleConfigurationList()
            if (jIsNil(inputAutomationModuleConfigurationList)):
                let logUtil: LogUtil = LogUtil.getInstance()
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.putF(jstr("inputAutomationModuleConfigurationList: ") & jstr(inputAutomationModuleConfigurationList), this, commonStrings.INIT)
                raise newJException("Exception", "")
            let inputAutomationModuleConfigurations: InputAutomationModuleConfigurations = newInputAutomationModuleConfigurations(inputAutomationConfiguration.getInputAutomationModuleConfigurationList())
            inputAutomationModuleConfigurations.remove(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration())
            this.init()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onRemove", e)

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationJFrame() {.used.} =
        discard InputAutomationJFrame.getInstance()
        InputAutomationJFrame.destroy()
        InputAutomationJFrame.create(default(InputAutomationBundleActivatorListenerInterface))
        InputAutomationJFrame.main(default(JArray[string]))
        discard InputAutomationJFrame.INPUTAUTOMATION_JFRAMEStatic


when defined(jClinits):
    proc jclinitInputAutomationJFrame*() =
        discard InputAutomationJFrame.INPUTAUTOMATION_JFRAMEStatic


when declared(newInputAutomationJFrameHook0):
    newInputAutomationJFrameHook0 = proc (): JFrame = newInputAutomationJFrame()

