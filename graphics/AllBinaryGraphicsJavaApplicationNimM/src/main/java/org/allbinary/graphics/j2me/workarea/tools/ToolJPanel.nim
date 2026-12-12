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
# package org.allbinary.graphics.j2me.workarea.tools

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/Font as FontModule
export FontModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/event/MouseAdapter as MouseAdapterModule
export MouseAdapterModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_1 as ToolJPanel_Anon_initComponents_1Module
export ToolJPanel_Anon_initComponents_1Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_2 as ToolJPanel_Anon_initComponents_2Module
export ToolJPanel_Anon_initComponents_2Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_3 as ToolJPanel_Anon_initComponents_3Module
export ToolJPanel_Anon_initComponents_3Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_4 as ToolJPanel_Anon_initComponents_4Module
export ToolJPanel_Anon_initComponents_4Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_5 as ToolJPanel_Anon_initComponents_5Module
export ToolJPanel_Anon_initComponents_5Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_6 as ToolJPanel_Anon_initComponents_6Module
export ToolJPanel_Anon_initComponents_6Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_7 as ToolJPanel_Anon_initComponents_7Module
export ToolJPanel_Anon_initComponents_7Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_8 as ToolJPanel_Anon_initComponents_8Module
export ToolJPanel_Anon_initComponents_8Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_9 as ToolJPanel_Anon_initComponents_9Module
export ToolJPanel_Anon_initComponents_9Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_10 as ToolJPanel_Anon_initComponents_10Module
export ToolJPanel_Anon_initComponents_10Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_11 as ToolJPanel_Anon_initComponents_11Module
export ToolJPanel_Anon_initComponents_11Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_12 as ToolJPanel_Anon_initComponents_12Module
export ToolJPanel_Anon_initComponents_12Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_13 as ToolJPanel_Anon_initComponents_13Module
export ToolJPanel_Anon_initComponents_13Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_14 as ToolJPanel_Anon_initComponents_14Module
export ToolJPanel_Anon_initComponents_14Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_15 as ToolJPanel_Anon_initComponents_15Module
export ToolJPanel_Anon_initComponents_15Module
import org/allbinary/graphics/j2me/workarea/tools/ToolJPanel_Anon_initComponents_16 as ToolJPanel_Anon_initComponents_16Module
export ToolJPanel_Anon_initComponents_16Module

type
    ToolJPanel* = ref object of JPanel
        arcJButton*: JButton
        charJButton*: JButton
        colorJList*: JList
        colorJPanel*: JPanel
        dottedArcJButton*: JButton
        dottedFillArcJButton*: JButton
        dottedFillRectJButton*: JButton
        dottedFillRountRectJButton*: JButton
        dottedLineJButton*: JButton
        dottedRectButton*: JButton
        fillArcJButton*: JButton
        fillRectJButton*: JButton
        fillRoundRectJButton*: JButton
        imageJButton*: JButton
        lineJButton*: JButton
        rectJButton*: JButton
        roundRectJButton*: JButton
        stringJButton*: JButton

proc newToolJPanel*(): ToolJPanel
proc initToolJPanel*(this: ToolJPanel)
method initComponents*(this: ToolJPanel)
method dottedFillRountRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method dottedFillArcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method dottedFillRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method dottedArcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method dottedRectButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method dottedLineJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method fillRoundRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method fillRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method fillArcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method imageJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method roundRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method charJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method stringJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method arcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent)
method rectJButtonMouseClicked*(this: ToolJPanel, evt: MouseEvent)
method lineJButtonMouseClicked*(this: ToolJPanel, evt: MouseEvent)

import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule
import org/allbinary/graphics/j2me/workarea/tools/ToolFactory as ToolFactoryModule
export ToolFactoryModule


# Java field initializers run after the base initializer
proc initFieldsToolJPanel(this: ToolJPanel) =
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initToolJPanel*(this: ToolJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsToolJPanel()
        this.initComponents()

proc newToolJPanel*(): ToolJPanel =
    result = jnewNamed(ToolJPanel(), "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel")
    initToolJPanel(result)

method initComponents*(this: ToolJPanel) =
        this.lineJButton = newJButton()
        this.rectJButton = newJButton()
        this.arcJButton = newJButton()
        this.stringJButton = newJButton()
        this.charJButton = newJButton()
        this.roundRectJButton = newJButton()
        this.imageJButton = newJButton()
        this.fillArcJButton = newJButton()
        this.fillRectJButton = newJButton()
        this.fillRoundRectJButton = newJButton()
        this.dottedLineJButton = newJButton()
        this.dottedRectButton = newJButton()
        this.dottedArcJButton = newJButton()
        this.dottedFillRectJButton = newJButton()
        this.dottedFillArcJButton = newJButton()
        this.dottedFillRountRectJButton = newJButton()
        this.colorJPanel = newJPanel()
        this.colorJList = newJList()
        this.setLayout(newGridLayout(17, 1))
        this.lineJButton.setFont(newFont("Dialog", 0, 10))
        this.lineJButton.setText(LinesGraphicItem.getStaticName())
        this.lineJButton.addMouseListener(newToolJPanel_Anon_initComponents_1(this))
        this.add(this.lineJButton)
        this.rectJButton.setFont(newFont("Dialog", 0, 10))
        this.rectJButton.setText("Rect")
        this.rectJButton.addMouseListener(newToolJPanel_Anon_initComponents_2(this))
        this.add(this.rectJButton)
        this.arcJButton.setFont(newFont("Dialog", 0, 10))
        this.arcJButton.setText("Arc")
        this.arcJButton.addMouseListener(newToolJPanel_Anon_initComponents_3(this))
        this.add(this.arcJButton)
        this.stringJButton.setFont(newFont("Dialog", 0, 10))
        this.stringJButton.setText("String")
        this.stringJButton.addMouseListener(newToolJPanel_Anon_initComponents_4(this))
        this.add(this.stringJButton)
        this.charJButton.setFont(newFont("Dialog", 0, 10))
        this.charJButton.setText("Char")
        this.charJButton.addMouseListener(newToolJPanel_Anon_initComponents_5(this))
        this.add(this.charJButton)
        this.roundRectJButton.setFont(newFont("Dialog", 0, 10))
        this.roundRectJButton.setText("Round Rect")
        this.roundRectJButton.addMouseListener(newToolJPanel_Anon_initComponents_6(this))
        this.add(this.roundRectJButton)
        this.imageJButton.setFont(newFont("Dialog", 0, 10))
        this.imageJButton.setText("Image")
        this.imageJButton.addMouseListener(newToolJPanel_Anon_initComponents_7(this))
        this.add(this.imageJButton)
        this.fillArcJButton.setFont(newFont("Dialog", 0, 10))
        this.fillArcJButton.setText("Fill Arc")
        this.fillArcJButton.addMouseListener(newToolJPanel_Anon_initComponents_8(this))
        this.add(this.fillArcJButton)
        this.fillRectJButton.setFont(newFont("Dialog", 0, 10))
        this.fillRectJButton.setText("Fill Rect")
        this.fillRectJButton.addMouseListener(newToolJPanel_Anon_initComponents_9(this))
        this.add(this.fillRectJButton)
        this.fillRoundRectJButton.setFont(newFont("Dialog", 0, 10))
        this.fillRoundRectJButton.setText("Fill Rnd Rect")
        this.fillRoundRectJButton.addMouseListener(newToolJPanel_Anon_initComponents_10(this))
        this.add(this.fillRoundRectJButton)
        this.dottedLineJButton.setFont(newFont("Dialog", 0, 10))
        this.dottedLineJButton.setText("Dot Line")
        this.dottedLineJButton.addMouseListener(newToolJPanel_Anon_initComponents_11(this))
        this.add(this.dottedLineJButton)
        this.dottedRectButton.setFont(newFont("Dialog", 0, 10))
        this.dottedRectButton.setText("Dot Rect")
        this.dottedRectButton.addMouseListener(newToolJPanel_Anon_initComponents_12(this))
        this.add(this.dottedRectButton)
        this.dottedArcJButton.setFont(newFont("Dialog", 0, 10))
        this.dottedArcJButton.setText("Dot Arc")
        this.dottedArcJButton.addMouseListener(newToolJPanel_Anon_initComponents_13(this))
        this.add(this.dottedArcJButton)
        this.dottedFillRectJButton.setFont(newFont("Dialog", 0, 10))
        this.dottedFillRectJButton.setText("Dot Fill Rect")
        this.dottedFillRectJButton.addMouseListener(newToolJPanel_Anon_initComponents_14(this))
        this.add(this.dottedFillRectJButton)
        this.dottedFillArcJButton.setFont(newFont("Dialog", 0, 10))
        this.dottedFillArcJButton.setText("Dot Fill Arc")
        this.dottedFillArcJButton.addMouseListener(newToolJPanel_Anon_initComponents_15(this))
        this.add(this.dottedFillArcJButton)
        this.dottedFillRountRectJButton.setFont(newFont("Dialog", 0, 10))
        this.dottedFillRountRectJButton.setText("Dot Fill Rnd Rect")
        this.dottedFillRountRectJButton.addMouseListener(newToolJPanel_Anon_initComponents_16(this))
        this.add(this.dottedFillRountRectJButton)
        this.colorJPanel.setLayout(newGridLayout(1, 1))
        this.colorJPanel.add(this.colorJList)
        this.add(this.colorJPanel)

method dottedFillRountRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.dottedFillRountRectJButton.getText())

method dottedFillArcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.dottedFillArcJButton.getText())

method dottedFillRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.dottedFillRectJButton.getText())

method dottedArcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.dottedArcJButton.getText())

method dottedRectButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.dottedRectButton.getText())

method dottedLineJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.dottedLineJButton.getText())

method fillRoundRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.fillRoundRectJButton.getText())

method fillRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.fillRectJButton.getText())

method fillArcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.fillArcJButton.getText())

method imageJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.imageJButton.getText())

method roundRectJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.roundRectJButton.getText())

method charJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.charJButton.getText())

method stringJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.stringJButton.getText())

method arcJButtonMousePressed*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.arcJButton.getText())

method rectJButtonMouseClicked*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.rectJButton.getText())

method lineJButtonMouseClicked*(this: ToolJPanel, evt: MouseEvent) =
        ToolFactory.getInstance().setSelectedTool(this.lineJButton.getText())

when declared(newToolJPanelHook0):
    newToolJPanelHook0 = proc (): JPanel = newToolJPanel()

