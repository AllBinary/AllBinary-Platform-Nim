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
# package org.allbinary.game.displayable.screen

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Command as CommandModule
export CommandModule
import javax/microedition/lcdui/CommandListener as CommandListenerModule
export CommandListenerModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/form/item/CustomTextBox as CustomTextBoxModule
export CustomTextBoxModule
import org/allbinary/graphics/paint/Paintable as PaintableModule
export PaintableModule

type
    LicenseRegistrationTextBox* = ref object of CustomTextBox
        logUtilOfLicenseRegistrationTextBox*: LogUtil
        pleaseWaitPaintable*: Paintable
        paintable*: Paintable

proc newLicenseRegistrationTextBox*(cmdListener: CommandListener, backgrounBasicColor: BasicColor, foregroundBasicColor: BasicColor): LicenseRegistrationTextBox
proc initLicenseRegistrationTextBox*(this: LicenseRegistrationTextBox, cmdListener: CommandListener, backgrounBasicColor: BasicColor, foregroundBasicColor: BasicColor)
method initCommands*(this: LicenseRegistrationTextBox, cmdListener: CommandListener)
method open*(this: LicenseRegistrationTextBox)
method close*(this: LicenseRegistrationTextBox)
method paint*(this: LicenseRegistrationTextBox, graphics: Graphics)
method submit*(this: LicenseRegistrationTextBox)

import javax/microedition/lcdui/Font as FontModule
export FontModule
import javax/microedition/lcdui/TextField as TextFieldModule
export TextFieldModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/game/commands/GameCommandsFactory as GameCommandsFactoryModule
export GameCommandsFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/paint/NullPaintable as NullPaintableModule
export NullPaintableModule
import org/allbinary/graphics/paint/SimpleTextPaintable as SimpleTextPaintableModule
export SimpleTextPaintableModule
import org/allbinary/input/event/VirtualKeyboardEventHandler as VirtualKeyboardEventHandlerModule
export VirtualKeyboardEventHandlerModule

var LicenseRegistrationTextBox_DISPLAY_COMMANDValue: Command
var LicenseRegistrationTextBox_DISPLAY_COMMANDSet = false
var LicenseRegistrationTextBox_DISPLAY_COMMANDFailed = false
proc DISPLAY_COMMAND*(t: typedesc[LicenseRegistrationTextBox]): Command =
    if not LicenseRegistrationTextBox_DISPLAY_COMMANDSet:
        LicenseRegistrationTextBox_DISPLAY_COMMANDSet = true
        try:
            LicenseRegistrationTextBox_DISPLAY_COMMANDValue = newCommand("Register", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3)
        except JException:
            LicenseRegistrationTextBox_DISPLAY_COMMANDFailed = true
            raise
    elif LicenseRegistrationTextBox_DISPLAY_COMMANDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LicenseRegistrationTextBox")
    LicenseRegistrationTextBox_DISPLAY_COMMANDValue

var LicenseRegistrationTextBox_SUBMIT_COMMANDValue: Command
var LicenseRegistrationTextBox_SUBMIT_COMMANDSet = false
var LicenseRegistrationTextBox_SUBMIT_COMMANDFailed = false
proc SUBMIT_COMMAND*(t: typedesc[LicenseRegistrationTextBox]): Command =
    if not LicenseRegistrationTextBox_SUBMIT_COMMANDSet:
        LicenseRegistrationTextBox_SUBMIT_COMMANDSet = true
        try:
            LicenseRegistrationTextBox_SUBMIT_COMMANDValue = newCommand("Submit", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3)
        except JException:
            LicenseRegistrationTextBox_SUBMIT_COMMANDFailed = true
            raise
    elif LicenseRegistrationTextBox_SUBMIT_COMMANDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LicenseRegistrationTextBox")
    LicenseRegistrationTextBox_SUBMIT_COMMANDValue


# Java field initializers run after the base initializer
proc initFieldsLicenseRegistrationTextBox(this: LicenseRegistrationTextBox) =
    this.logUtilOfLicenseRegistrationTextBox = LogUtil.getInstance()
    this.pleaseWaitPaintable = newSimpleTextPaintable(this.commonStrings.PLEASE_WAIT, BasicColorFactory.getInstance().WHITE)
    this.paintable = NullPaintable.getInstance()
    discard

proc initLicenseRegistrationTextBox*(this: LicenseRegistrationTextBox, cmdListener: CommandListener, backgrounBasicColor: BasicColor, foregroundBasicColor: BasicColor) =
        initCustomTextBox(this, cmdListener, "Enter Registration Code:", StringUtil.getInstance().EMPTY_STRING, 60, TextField.ANY, Font.getDefaultFont(), backgrounBasicColor, foregroundBasicColor)
        this.initFieldsLicenseRegistrationTextBox()

proc newLicenseRegistrationTextBox*(cmdListener: CommandListener, backgrounBasicColor: BasicColor, foregroundBasicColor: BasicColor): LicenseRegistrationTextBox =
    result = jnewNamed(LicenseRegistrationTextBox(), "org.allbinary.game.displayable.screen.LicenseRegistrationTextBox")
    initLicenseRegistrationTextBox(result, cmdListener, backgrounBasicColor, foregroundBasicColor)

method initCommands*(this: LicenseRegistrationTextBox, cmdListener: CommandListener) =
        this.removeAllCommands()
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        this.addCommand(GameCommandsFactory.getInstance().TOGGLE_KEYBOARD)
        this.addCommand(LicenseRegistrationTextBox.SUBMIT_COMMAND)
        this.setCommandListener(cmdListener)

method open*(this: LicenseRegistrationTextBox) =
        try:
            var virtualKeyboardEventHandler: VirtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance()
            virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.SHOW_EVENT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfLicenseRegistrationTextBox.put(this.commonStrings.EXCEPTION, this, "open", e)
        jSuperStatement(procCall(CustomTextBox(this).open()))
        this.paintable = NullPaintable.getInstance()
        this.repaint()

method close*(this: LicenseRegistrationTextBox) =
        try:
            var virtualKeyboardEventHandler: VirtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance()
            virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.HIDE_EVENT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfLicenseRegistrationTextBox.put(this.commonStrings.EXCEPTION, this, "open", e)
        this.paintable = this.pleaseWaitPaintable
        this.repaint()
        jSuperStatement(procCall(CustomTextBox(this).close()))

method paint*(this: LicenseRegistrationTextBox, graphics: Graphics) =
        jSuperStatement(procCall(CustomTextBox(this).paint(graphics)))
        this.paintable.paint(graphics)

method submit*(this: LicenseRegistrationTextBox) =
        var commandListener: CommandListener = this.getCustomCommandListener()
        commandListener.commandAction(LicenseRegistrationTextBox.SUBMIT_COMMAND, this)

when defined(jStaticCheck):
    proc jStaticCheckLicenseRegistrationTextBox() {.used.} =
        discard LicenseRegistrationTextBox.DISPLAY_COMMAND
        discard LicenseRegistrationTextBox.SUBMIT_COMMAND


when defined(jClinits):
    proc jclinitLicenseRegistrationTextBox*() =
        discard LicenseRegistrationTextBox.DISPLAY_COMMAND
        discard LicenseRegistrationTextBox.SUBMIT_COMMAND


when declared(newLicenseRegistrationTextBoxHook3):
    newLicenseRegistrationTextBoxHook3 = proc (cmdListener: CommandListener, backgrounBasicColor: BasicColor, foregroundBasicColor: BasicColor): CustomTextBox = newLicenseRegistrationTextBox(cmdListener, backgrounBasicColor, foregroundBasicColor)

