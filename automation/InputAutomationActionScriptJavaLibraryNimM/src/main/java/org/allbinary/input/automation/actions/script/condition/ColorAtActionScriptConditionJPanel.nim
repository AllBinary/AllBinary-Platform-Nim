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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Short as ShortModule
export ShortModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionJPanel_Anon_initComponents_1 as ColorAtActionScriptConditionJPanel_Anon_initComponents_1Module
export ColorAtActionScriptConditionJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionJPanel_Anon_initComponents_2 as ColorAtActionScriptConditionJPanel_Anon_initComponents_2Module
export ColorAtActionScriptConditionJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionInterface as ColorAtActionScriptConditionInterfaceModule
export ColorAtActionScriptConditionInterfaceModule

type
    ColorAtActionScriptConditionJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        colorAtActionScriptConditionInterface*: ColorAtActionScriptConditionInterface
        blueJLabel*: JLabel
        colorAtActionJButton*: JButton
        colorAtActionJDialog*: JDialog
        colorAtXJTextField*: JTextField
        colorAtYJTextField*: JTextField
        colorRangeJLabel*: JLabel
        greenJLabel*: JLabel
        jLabel1*: JLabel
        locationJLabel*: JLabel
        maxBlueJTextField*: JTextField
        maxGreenJTextField*: JTextField
        maxJLabel*: JLabel
        maxRedJTextField*: JTextField
        minBlueJTextField*: JTextField
        minGreenJTextField*: JTextField
        minJLabel*: JLabel
        minRedJTextField*: JTextField
        okJButton*: JButton
        redJLabel*: JLabel
        titleJLabel*: JLabel
        xJLabel*: JLabel
        yJLabel*: JLabel

proc newColorAtActionScriptConditionJPanel*(colorAtActionScriptConditionInterface: ColorAtActionScriptConditionInterface): ColorAtActionScriptConditionJPanel
proc initColorAtActionScriptConditionJPanel*(this: ColorAtActionScriptConditionJPanel, colorAtActionScriptConditionInterface: ColorAtActionScriptConditionInterface)
method set*(this: ColorAtActionScriptConditionJPanel)
method update*(this: ColorAtActionScriptConditionJPanel)
method getColorAtXJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setColorAtXJTextField*(this: ColorAtActionScriptConditionJPanel, colorAtXJTextField: JTextField)
method getColorAtYJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setColorAtYJTextField*(this: ColorAtActionScriptConditionJPanel, colorAtYJTextField: JTextField)
method getMaxBlueJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setMaxBlueJTextField*(this: ColorAtActionScriptConditionJPanel, maxBlueJTextField: JTextField)
method getMaxGreenJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setMaxGreenJTextField*(this: ColorAtActionScriptConditionJPanel, maxGreenJTextField: JTextField)
method getMaxRedJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setMaxRedJTextField*(this: ColorAtActionScriptConditionJPanel, maxRedJTextField: JTextField)
method getMinBlueJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setMinBlueJTextField*(this: ColorAtActionScriptConditionJPanel, minBlueJTextField: JTextField)
method getMinGreenJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setMinGreenJTextField*(this: ColorAtActionScriptConditionJPanel, minGreenJTextField: JTextField)
method getMinRedJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.}
method setMinRedJTextField*(this: ColorAtActionScriptConditionJPanel, minRedJTextField: JTextField)
method getYJLabel*(this: ColorAtActionScriptConditionJPanel): JLabel {.discardable.}
method setYJLabel*(this: ColorAtActionScriptConditionJPanel, yJLabel: JLabel)
method getColorAtActionJDialog*(this: ColorAtActionScriptConditionJPanel): JDialog {.discardable.}
method setColorAtActionJDialog*(this: ColorAtActionScriptConditionJPanel, colorAtActionJDialog: JDialog)
method initComponents*(this: ColorAtActionScriptConditionJPanel)
method okJButtonActionPerformed*(this: ColorAtActionScriptConditionJPanel, evt: ActionEvent)
method colorAtActionJButtonActionPerformed*(this: ColorAtActionScriptConditionJPanel, evt: ActionEvent)

import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/media/image/analysis/ColorRangeInterface as ColorRangeInterfaceModule
export ColorRangeInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsColorAtActionScriptConditionJPanel(this: ColorAtActionScriptConditionJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initColorAtActionScriptConditionJPanel*(this: ColorAtActionScriptConditionJPanel, colorAtActionScriptConditionInterface: ColorAtActionScriptConditionInterface) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsColorAtActionScriptConditionJPanel()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface
        this.set()

proc newColorAtActionScriptConditionJPanel*(colorAtActionScriptConditionInterface: ColorAtActionScriptConditionInterface): ColorAtActionScriptConditionJPanel =
    result = jnewNamed(ColorAtActionScriptConditionJPanel(), "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel")
    initColorAtActionScriptConditionJPanel(result, colorAtActionScriptConditionInterface)

method set*(this: ColorAtActionScriptConditionJPanel) =
        var colorRangeInterface: ColorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface()
        this.getMinRedJTextField().setText(jstr(colorRangeInterface.getMinRed()))
        this.getMaxRedJTextField().setText(jstr(colorRangeInterface.getMaxRed()))
        this.getMinGreenJTextField().setText(jstr(colorRangeInterface.getMinGreen()))
        this.getMaxGreenJTextField().setText(jstr(colorRangeInterface.getMaxGreen()))
        this.getMinBlueJTextField().setText(jstr(colorRangeInterface.getMinBlue()))
        this.getMaxBlueJTextField().setText(jstr(colorRangeInterface.getMaxBlue()))
        this.getColorAtXJTextField().setText(jstr(this.colorAtActionScriptConditionInterface.getPoint().x))
        this.getColorAtYJTextField().setText(jstr(this.colorAtActionScriptConditionInterface.getPoint().y))
        this.colorAtActionScriptConditionInterface.log()

method update*(this: ColorAtActionScriptConditionJPanel) =
        var colorRangeInterface: ColorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface()
        colorRangeInterface.setMinRed(jValueOfInt(this.getMinRedJTextField().getText()).intValue())
        colorRangeInterface.setMaxRed(jValueOfInt(this.getMaxRedJTextField().getText()).intValue())
        colorRangeInterface.setMinGreen(jValueOfInt(this.getMinGreenJTextField().getText()).intValue())
        colorRangeInterface.setMaxGreen(jValueOfInt(this.getMaxGreenJTextField().getText()).intValue())
        colorRangeInterface.setMinBlue(jValueOfInt(this.getMinBlueJTextField().getText()).intValue())
        colorRangeInterface.setMaxBlue(jValueOfInt(this.getMaxBlueJTextField().getText()).intValue())
        var xString: string = this.getColorAtXJTextField().getText()
        if (not StringValidationUtil.getInstance().isEmpty(xString)) and StringValidationUtil.getInstance().isNumber(xString):
            this.colorAtActionScriptConditionInterface.getPoint().x = jParseInt(xString)
        var yString: string = this.getColorAtYJTextField().getText()
        if (not StringValidationUtil.getInstance().isEmpty(yString)) and StringValidationUtil.getInstance().isNumber(yString):
            this.colorAtActionScriptConditionInterface.getPoint().y = jParseInt(xString)
        this.colorAtActionScriptConditionInterface.log()

method getColorAtXJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.colorAtXJTextField

method setColorAtXJTextField*(this: ColorAtActionScriptConditionJPanel, colorAtXJTextField: JTextField) =
        this.colorAtXJTextField = colorAtXJTextField

method getColorAtYJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.colorAtYJTextField

method setColorAtYJTextField*(this: ColorAtActionScriptConditionJPanel, colorAtYJTextField: JTextField) =
        this.colorAtYJTextField = colorAtYJTextField

method getMaxBlueJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.maxBlueJTextField

method setMaxBlueJTextField*(this: ColorAtActionScriptConditionJPanel, maxBlueJTextField: JTextField) =
        this.maxBlueJTextField = maxBlueJTextField

method getMaxGreenJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.maxGreenJTextField

method setMaxGreenJTextField*(this: ColorAtActionScriptConditionJPanel, maxGreenJTextField: JTextField) =
        this.maxGreenJTextField = maxGreenJTextField

method getMaxRedJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.maxRedJTextField

method setMaxRedJTextField*(this: ColorAtActionScriptConditionJPanel, maxRedJTextField: JTextField) =
        this.maxRedJTextField = maxRedJTextField

method getMinBlueJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.minBlueJTextField

method setMinBlueJTextField*(this: ColorAtActionScriptConditionJPanel, minBlueJTextField: JTextField) =
        this.minBlueJTextField = minBlueJTextField

method getMinGreenJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.minGreenJTextField

method setMinGreenJTextField*(this: ColorAtActionScriptConditionJPanel, minGreenJTextField: JTextField) =
        this.minGreenJTextField = minGreenJTextField

method getMinRedJTextField*(this: ColorAtActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.minRedJTextField

method setMinRedJTextField*(this: ColorAtActionScriptConditionJPanel, minRedJTextField: JTextField) =
        this.minRedJTextField = minRedJTextField

method getYJLabel*(this: ColorAtActionScriptConditionJPanel): JLabel {.discardable.} =
        return this.yJLabel

method setYJLabel*(this: ColorAtActionScriptConditionJPanel, yJLabel: JLabel) =
        this.yJLabel = yJLabel

method getColorAtActionJDialog*(this: ColorAtActionScriptConditionJPanel): JDialog {.discardable.} =
        return this.colorAtActionJDialog

method setColorAtActionJDialog*(this: ColorAtActionScriptConditionJPanel, colorAtActionJDialog: JDialog) =
        this.colorAtActionJDialog = colorAtActionJDialog

method initComponents*(this: ColorAtActionScriptConditionJPanel) =
        this.colorAtActionJDialog = newJDialog()
        this.titleJLabel = newJLabel()
        this.locationJLabel = newJLabel()
        this.colorAtXJTextField = newJTextField()
        this.xJLabel = newJLabel()
        this.yJLabel = newJLabel()
        this.colorAtYJTextField = newJTextField()
        this.colorRangeJLabel = newJLabel()
        this.redJLabel = newJLabel()
        this.minJLabel = newJLabel()
        this.maxJLabel = newJLabel()
        this.greenJLabel = newJLabel()
        this.blueJLabel = newJLabel()
        this.minRedJTextField = newJTextField()
        this.maxRedJTextField = newJTextField()
        this.maxGreenJTextField = newJTextField()
        this.minBlueJTextField = newJTextField()
        this.maxBlueJTextField = newJTextField()
        this.okJButton = newJButton()
        this.minGreenJTextField = newJTextField()
        this.colorAtActionJButton = newJButton()
        this.jLabel1 = newJLabel()
        this.colorAtActionJDialog.setMinimumSize(newDimension(350, 250))
        this.titleJLabel.setText("              Color At Action Options            ")
        this.locationJLabel.setText("Location:")
        this.xJLabel.setText("X:")
        this.yJLabel.setText("Y:")
        this.colorRangeJLabel.setText("Color Range")
        this.redJLabel.setText("Red:")
        this.minJLabel.setText("Minimum")
        this.maxJLabel.setText("Maximum")
        this.greenJLabel.setText("Green:")
        this.blueJLabel.setText("Blue:")
        this.okJButton.setText("OK")
        this.okJButton.addActionListener(newColorAtActionScriptConditionJPanel_Anon_initComponents_1(this))
        var colorAtActionJDialogLayout: GroupLayout = newGroupLayout(this.colorAtActionJDialog.getContentPane())
        this.colorAtActionJDialog.getContentPane().setLayout(colorAtActionJDialogLayout)
        colorAtActionJDialogLayout.setHorizontalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.okJButton).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.blueJLabel).addComponent(this.greenJLabel).addComponent(this.redJLabel).addComponent(this.colorRangeJLabel)).addGap(29, 29, 29)).addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(this.locationJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.xJLabel).addGap(18, 18, 18))).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.minBlueJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent(this.minGreenJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent(this.minJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.minRedJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent(this.colorAtXJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE)).addGap(16, 16, 16))).addGap(6, 6, 6).addComponent(this.yJLabel).addGap(24, 24, 24).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.maxJLabel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, colorAtActionJDialogLayout.createSequentialGroup().addGap(1, 1, 1).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.maxBlueJTextField, GroupLayout.Alignment.TRAILING).addComponent(this.maxRedJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 43, Short.MAX_VALUE).addComponent(this.maxGreenJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE))).addComponent(this.colorAtYJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 44, Short.MAX_VALUE)).addGap(22, 22, 22)).addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(33, 33, 33)))))
        colorAtActionJDialogLayout.setVerticalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(15, 15, 15).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.xJLabel).addComponent(this.locationJLabel).addComponent(this.colorAtXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.yJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.minJLabel).addComponent(this.colorRangeJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.redJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.greenJLabel).addComponent(this.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.blueJLabel).addComponent(this.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 17, Short.MAX_VALUE).addComponent(this.okJButton)).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(14, 14, 14).addComponent(this.colorAtYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addContainerGap()))
        this.setPreferredSize(newDimension(100, 0))
        this.colorAtActionJButton.setText("Edit")
        this.colorAtActionJButton.addActionListener(newColorAtActionScriptConditionJPanel_Anon_initComponents_2(this))
        this.jLabel1.setText("Color At:")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, Short.MAX_VALUE).addComponent(this.colorAtActionJButton)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.colorAtActionJButton)))

method okJButtonActionPerformed*(this: ColorAtActionScriptConditionJPanel, evt: ActionEvent) =
        this.update()
        this.getColorAtActionJDialog().setVisible(false)

method colorAtActionJButtonActionPerformed*(this: ColorAtActionScriptConditionJPanel, evt: ActionEvent) =
        this.getColorAtActionJDialog().setVisible(true)

when declared(newColorAtActionScriptConditionJPanelHook1):
    newColorAtActionScriptConditionJPanelHook1 = proc (colorAtActionScriptConditionInterface: ColorAtActionScriptConditionInterface): JPanel = newColorAtActionScriptConditionJPanel(colorAtActionScriptConditionInterface)

