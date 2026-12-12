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
# package org.allbinary.input.automation.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface as ProfileActionScriptItemInterfaceModule
export ProfileActionScriptItemInterfaceModule
import org/allbinary/input/automation/actions/script/JPopupMenu as JPopupMenuModule
export JPopupMenuModule

type
    ProfileActionScriptItem* = ref object of DefaultMutableTreeNode
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        jPopupMenu*: JPopupMenu

converter jAsProfileActionScriptItemInterface*(value: ProfileActionScriptItem): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
converter jAsActionListener*(value: ProfileActionScriptItem): ActionListener = cast[ActionListener](value)
proc newProfileActionScriptItem*(label: string, node: Node): ProfileActionScriptItem
proc newProfileActionScriptItem*(label: string): ProfileActionScriptItem
proc initProfileActionScriptItem*(this: ProfileActionScriptItem, label: string, node: Node)
proc initProfileActionScriptItem*(this: ProfileActionScriptItem, label: string)
method init*(this: ProfileActionScriptItem)
method process*(this: ProfileActionScriptItem, frame: int64)
method getJPopupMenu*(this: ProfileActionScriptItem): JPopupMenu {.discardable.}
method showDialog*(this: ProfileActionScriptItem)
method actionPerformed*(this: ProfileActionScriptItem, actionEvent: ActionEvent)
method setJPopupMenu*(this: ProfileActionScriptItem, jPopupMenu: JPopupMenu)

var ProfileActionScriptItem_EDITValue: string
var ProfileActionScriptItem_EDITSet = false
var ProfileActionScriptItem_EDITFailed = false
proc EDIT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_EDITSet:
        ProfileActionScriptItem_EDITSet = true
        try:
            ProfileActionScriptItem_EDITValue = "Edit"
        except JException:
            ProfileActionScriptItem_EDITFailed = true
            raise
    elif ProfileActionScriptItem_EDITFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_EDITValue

var ProfileActionScriptItem_DELETEValue: string
var ProfileActionScriptItem_DELETESet = false
var ProfileActionScriptItem_DELETEFailed = false
proc DELETE*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_DELETESet:
        ProfileActionScriptItem_DELETESet = true
        try:
            ProfileActionScriptItem_DELETEValue = "Delete"
        except JException:
            ProfileActionScriptItem_DELETEFailed = true
            raise
    elif ProfileActionScriptItem_DELETEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_DELETEValue

var ProfileActionScriptItem_NEW_CONDITIONValue: string
var ProfileActionScriptItem_NEW_CONDITIONSet = false
var ProfileActionScriptItem_NEW_CONDITIONFailed = false
proc NEW_CONDITION*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_CONDITIONSet:
        ProfileActionScriptItem_NEW_CONDITIONSet = true
        try:
            ProfileActionScriptItem_NEW_CONDITIONValue = "New Condition"
        except JException:
            ProfileActionScriptItem_NEW_CONDITIONFailed = true
            raise
    elif ProfileActionScriptItem_NEW_CONDITIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_CONDITIONValue

var ProfileActionScriptItem_NEW_INPUTValue: string
var ProfileActionScriptItem_NEW_INPUTSet = false
var ProfileActionScriptItem_NEW_INPUTFailed = false
proc NEW_INPUT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_INPUTSet:
        ProfileActionScriptItem_NEW_INPUTSet = true
        try:
            ProfileActionScriptItem_NEW_INPUTValue = "New Input"
        except JException:
            ProfileActionScriptItem_NEW_INPUTFailed = true
            raise
    elif ProfileActionScriptItem_NEW_INPUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_INPUTValue

var ProfileActionScriptItem_NEW_OUTPUTValue: string
var ProfileActionScriptItem_NEW_OUTPUTSet = false
var ProfileActionScriptItem_NEW_OUTPUTFailed = false
proc NEW_OUTPUT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_OUTPUTSet:
        ProfileActionScriptItem_NEW_OUTPUTSet = true
        try:
            ProfileActionScriptItem_NEW_OUTPUTValue = "New Output"
        except JException:
            ProfileActionScriptItem_NEW_OUTPUTFailed = true
            raise
    elif ProfileActionScriptItem_NEW_OUTPUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_OUTPUTValue

var ProfileActionScriptItem_NEW_COLOR_ATValue: string
var ProfileActionScriptItem_NEW_COLOR_ATSet = false
var ProfileActionScriptItem_NEW_COLOR_ATFailed = false
proc NEW_COLOR_AT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_COLOR_ATSet:
        ProfileActionScriptItem_NEW_COLOR_ATSet = true
        try:
            ProfileActionScriptItem_NEW_COLOR_ATValue = "Color At"
        except JException:
            ProfileActionScriptItem_NEW_COLOR_ATFailed = true
            raise
    elif ProfileActionScriptItem_NEW_COLOR_ATFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_COLOR_ATValue

var ProfileActionScriptItem_NEW_TIME_INTERVALValue: string
var ProfileActionScriptItem_NEW_TIME_INTERVALSet = false
var ProfileActionScriptItem_NEW_TIME_INTERVALFailed = false
proc NEW_TIME_INTERVAL*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_TIME_INTERVALSet:
        ProfileActionScriptItem_NEW_TIME_INTERVALSet = true
        try:
            ProfileActionScriptItem_NEW_TIME_INTERVALValue = "Time Interval"
        except JException:
            ProfileActionScriptItem_NEW_TIME_INTERVALFailed = true
            raise
    elif ProfileActionScriptItem_NEW_TIME_INTERVALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_TIME_INTERVALValue

var ProfileActionScriptItem_NEW_ALWAYSValue: string
var ProfileActionScriptItem_NEW_ALWAYSSet = false
var ProfileActionScriptItem_NEW_ALWAYSFailed = false
proc NEW_ALWAYS*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_ALWAYSSet:
        ProfileActionScriptItem_NEW_ALWAYSSet = true
        try:
            ProfileActionScriptItem_NEW_ALWAYSValue = "Always On/Off"
        except JException:
            ProfileActionScriptItem_NEW_ALWAYSFailed = true
            raise
    elif ProfileActionScriptItem_NEW_ALWAYSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_ALWAYSValue

var ProfileActionScriptItem_NEW_KEY_INPUTValue: string
var ProfileActionScriptItem_NEW_KEY_INPUTSet = false
var ProfileActionScriptItem_NEW_KEY_INPUTFailed = false
proc NEW_KEY_INPUT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_KEY_INPUTSet:
        ProfileActionScriptItem_NEW_KEY_INPUTSet = true
        try:
            ProfileActionScriptItem_NEW_KEY_INPUTValue = "Key"
        except JException:
            ProfileActionScriptItem_NEW_KEY_INPUTFailed = true
            raise
    elif ProfileActionScriptItem_NEW_KEY_INPUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_KEY_INPUTValue

var ProfileActionScriptItem_NEW_MOUSE_INPUTValue: string
var ProfileActionScriptItem_NEW_MOUSE_INPUTSet = false
var ProfileActionScriptItem_NEW_MOUSE_INPUTFailed = false
proc NEW_MOUSE_INPUT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_MOUSE_INPUTSet:
        ProfileActionScriptItem_NEW_MOUSE_INPUTSet = true
        try:
            ProfileActionScriptItem_NEW_MOUSE_INPUTValue = "Mouse"
        except JException:
            ProfileActionScriptItem_NEW_MOUSE_INPUTFailed = true
            raise
    elif ProfileActionScriptItem_NEW_MOUSE_INPUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_MOUSE_INPUTValue

var ProfileActionScriptItem_NEW_JOYSTICK_INPUTValue: string
var ProfileActionScriptItem_NEW_JOYSTICK_INPUTSet = false
var ProfileActionScriptItem_NEW_JOYSTICK_INPUTFailed = false
proc NEW_JOYSTICK_INPUT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_JOYSTICK_INPUTSet:
        ProfileActionScriptItem_NEW_JOYSTICK_INPUTSet = true
        try:
            ProfileActionScriptItem_NEW_JOYSTICK_INPUTValue = "Joystick"
        except JException:
            ProfileActionScriptItem_NEW_JOYSTICK_INPUTFailed = true
            raise
    elif ProfileActionScriptItem_NEW_JOYSTICK_INPUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_JOYSTICK_INPUTValue

var ProfileActionScriptItem_NEW_IMAGE_OUTPUTValue: string
var ProfileActionScriptItem_NEW_IMAGE_OUTPUTSet = false
var ProfileActionScriptItem_NEW_IMAGE_OUTPUTFailed = false
proc NEW_IMAGE_OUTPUT*(t: typedesc[ProfileActionScriptItem]): string =
    if not ProfileActionScriptItem_NEW_IMAGE_OUTPUTSet:
        ProfileActionScriptItem_NEW_IMAGE_OUTPUTSet = true
        try:
            ProfileActionScriptItem_NEW_IMAGE_OUTPUTValue = "Image"
        except JException:
            ProfileActionScriptItem_NEW_IMAGE_OUTPUTFailed = true
            raise
    elif ProfileActionScriptItem_NEW_IMAGE_OUTPUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProfileActionScriptItem")
    ProfileActionScriptItem_NEW_IMAGE_OUTPUTValue

import org/allbinary/input/automation/actions/script/JMenuItem as JMenuItemModule
export JMenuItemModule


# Java field initializers run after the base initializer
proc initFieldsProfileActionScriptItem(this: ProfileActionScriptItem) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initProfileActionScriptItem*(this: ProfileActionScriptItem, label: string, node: Node) =
        initDefaultMutableTreeNode(this, label)
        this.initFieldsProfileActionScriptItem()
        this.init()
        this.logUtil.putF(jstr("Label: ") & jstr(label), this, this.commonStrings.CONSTRUCTOR)

proc newProfileActionScriptItem*(label: string, node: Node): ProfileActionScriptItem =
    result = jnewNamed(ProfileActionScriptItem(), "org.allbinary.input.automation.actions.script.ProfileActionScriptItem")
    initProfileActionScriptItem(result, label, node)

proc initProfileActionScriptItem*(this: ProfileActionScriptItem, label: string) =
        initDefaultMutableTreeNode(this, label)
        this.initFieldsProfileActionScriptItem()
        this.init()
        this.logUtil.putF(jstr("Label: ") & jstr(label), this, this.commonStrings.CONSTRUCTOR)

proc newProfileActionScriptItem*(label: string): ProfileActionScriptItem =
    result = jnewNamed(ProfileActionScriptItem(), "org.allbinary.input.automation.actions.script.ProfileActionScriptItem")
    initProfileActionScriptItem(result, label)

method init*(this: ProfileActionScriptItem) =
        this.setJPopupMenu(newJPopupMenu())
        var jMenuItemEdit: JMenuItem = newJMenuItem(ProfileActionScriptItem.EDIT)
        var jMenuItemDelete: JMenuItem = newJMenuItem(ProfileActionScriptItem.DELETE)
        jMenuItemEdit.addActionListener(this)
        jMenuItemDelete.addActionListener(this)
        this.getJPopupMenu().add(jMenuItemEdit)
        this.getJPopupMenu().add(jMenuItemDelete)

method process*(this: ProfileActionScriptItem, frame: int64) =
        raise newJException("RuntimeException", "")

method getJPopupMenu*(this: ProfileActionScriptItem): JPopupMenu {.discardable.} =
        return this.jPopupMenu

method showDialog*(this: ProfileActionScriptItem) =
        raise newJException("RuntimeException", "")

method actionPerformed*(this: ProfileActionScriptItem, actionEvent: ActionEvent) =
        if actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.EDIT) == 0:
            this.showDialog()

method setJPopupMenu*(this: ProfileActionScriptItem, jPopupMenu: JPopupMenu) =
        this.jPopupMenu = jPopupMenu

when declared(newProfileActionScriptItemHook2):
    newProfileActionScriptItemHook2 = proc (label: string, node: Node): DefaultMutableTreeNode = newProfileActionScriptItem(label, node)

when declared(newProfileActionScriptItemHook1):
    newProfileActionScriptItemHook1 = proc (label: string): DefaultMutableTreeNode = newProfileActionScriptItem(label)

