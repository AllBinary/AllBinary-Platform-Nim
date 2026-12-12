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
# package org.allbinary.graphics.j2me.dialog

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/graphics/j2me/MyFrame as MyFrameModule
export MyFrameModule
import java/awt/Frame as FrameModule
export FrameModule
import java/awt/event/WindowAdapter as WindowAdapterModule
export WindowAdapterModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog_Anon_init_1 as NewWorkAreaJDialog_Anon_init_1Module
export NewWorkAreaJDialog_Anon_init_1Module
import org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog_Anon_initComponents_1 as NewWorkAreaJDialog_Anon_initComponents_1Module
export NewWorkAreaJDialog_Anon_initComponents_1Module
import org/allbinary/graphics/j2me/dialog/Dimension as DimensionModule
export DimensionModule
import org/allbinary/graphics/j2me/dialog/JTextField as JTextFieldModule
export JTextFieldModule

type
    NewWorkAreaJDialog* = ref object of JDialog
        parent*: MyFrame
        dimension*: Dimension
        xSizeJTextField*: JTextField
        ySizeJTextField*: JTextField
        nameJTextField*: JTextField

proc newNewWorkAreaJDialog*(parent: MyFrame, modal: bool, dimension: Dimension, newName: string): NewWorkAreaJDialog
proc initNewWorkAreaJDialog*(this: NewWorkAreaJDialog, parent: MyFrame, modal: bool, dimension: Dimension, newName: string)
method disposeNewDialog*(this: NewWorkAreaJDialog)
method initComponents*(this: NewWorkAreaJDialog)
method closeDialog*(this: NewWorkAreaJDialog, evt: WindowEvent)
proc main*(t: typedesc[NewWorkAreaJDialog], args: JArray[string])

import org/allbinary/graphics/j2me/GraphicsException as GraphicsExceptionModule
export GraphicsExceptionModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanel as WorkAreaJPanelModule
export WorkAreaJPanelModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanelInterface as WorkAreaJPanelInterfaceModule
export WorkAreaJPanelInterfaceModule
import org/allbinary/graphics/j2me/dialog/JButton as JButtonModule
export JButtonModule
import org/allbinary/graphics/j2me/dialog/GridLayout as GridLayoutModule
export GridLayoutModule
import org/allbinary/graphics/j2me/dialog/JLabel as JLabelModule
export JLabelModule


# Java field initializers run after the base initializer
proc initFieldsNewWorkAreaJDialog(this: NewWorkAreaJDialog) =
    
    
    
    
    
    discard

proc initNewWorkAreaJDialog*(this: NewWorkAreaJDialog, parent: MyFrame, modal: bool, dimension: Dimension, newName: string) =
        initJDialog(this, Frame(JObject(parent)), modal)
        this.initFieldsNewWorkAreaJDialog()
        try:
            this.initComponents()
            this.parent = parent
            this.xSizeJTextField = newJTextField("12")
            this.ySizeJTextField = newJTextField("12")
            this.nameJTextField = newJTextField(newName)
            this.dimension = dimension
            var submitButton: JButton = newJButton("Ok")
            submitButton.addActionListener(newNewWorkAreaJDialog_Anon_init_1(this))
            this.setSize(150, 100)
            this.getContentPane().setLayout(newGridLayout(5, 2))
            this.getContentPane().add(newJLabel("Please enter"))
            this.getContentPane().add(newJLabel(" the size."))
            this.getContentPane().add(newJLabel("Name:"))
            this.getContentPane().add(this.nameJTextField)
            this.getContentPane().add(newJLabel("X: "))
            this.getContentPane().add(this.xSizeJTextField)
            this.getContentPane().add(newJLabel("Y: "))
            this.getContentPane().add(this.ySizeJTextField)
            this.getContentPane().add(submitButton)
            this.show()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc newNewWorkAreaJDialog*(parent: MyFrame, modal: bool, dimension: Dimension, newName: string): NewWorkAreaJDialog =
    result = jnewNamed(NewWorkAreaJDialog(), "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog")
    initNewWorkAreaJDialog(result, parent, modal, dimension, newName)

method disposeNewDialog*(this: NewWorkAreaJDialog) =
        try:
            var canvasWidth: int32 = this.xSizeJTextField.getText()
            var canvasHeight: int32 = this.ySizeJTextField.getText()
            var newName: string = this.nameJTextField.getText()
            if (jIsNil(newName)):
                raise newGraphicsException("No Name", this, "disposeNewDialog")
            var workAreaJPanel: WorkAreaJPanel = newWorkAreaJPanel(newName, this.dimension, canvasWidth.intValue(), canvasHeight.intValue())
            workAreaJPanel.setLayout(newGridLayout(1, 1))
            this.parent.add(WorkAreaJPanelInterface(JObject(workAreaJPanel)))
            this.dispose()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method initComponents*(this: NewWorkAreaJDialog) =
        this.addWindowListener(newNewWorkAreaJDialog_Anon_initComponents_1(this))
        this.pack()

method closeDialog*(this: NewWorkAreaJDialog, evt: WindowEvent) =
        this.setVisible(false)
        this.dispose()

proc main*(t: typedesc[NewWorkAreaJDialog], args: JArray[string]) =
        try:
            newNewWorkAreaJDialog(newMyFrame(), true, newDimension(100, 100), "testing").show()
        except CatchableError as jcaught:
            discard

when defined(jStaticCheck):
    proc jStaticCheckNewWorkAreaJDialog() {.used.} =
        NewWorkAreaJDialog.main(default(JArray[string]))


when declared(newNewWorkAreaJDialogHook4):
    newNewWorkAreaJDialogHook4 = proc (parent: MyFrame, modal: bool, dimension: Dimension, newName: string): JDialog = newNewWorkAreaJDialog(parent, modal, dimension, newName)

