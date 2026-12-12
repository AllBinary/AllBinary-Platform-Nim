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
# package org.allbinary.content

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Command as CommandModule
export CommandModule
import android/content/Intent as IntentModule
export IntentModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

type
    CommandUriAction* = ref object of JObject
        logUtil*: LogUtil
        hashtable*: ABHashtable

proc newCommandUriAction*(): CommandUriAction
proc getInstance*(t: typedesc[CommandUriAction]): CommandUriAction {.discardable.}
method add*(this: CommandUriAction, command: Command, url: string) {.base.}
method process*(this: CommandUriAction, command: Command) {.base.}
method getIntent*(this: CommandUriAction, command: Command): Intent {.base, discardable.}

import android/net/Uri as UriModule
export UriModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var CommandUriAction_instanceValue: CommandUriAction
var CommandUriAction_instanceSet = false
var CommandUriAction_instanceFailed = false
proc instance*(t: typedesc[CommandUriAction]): CommandUriAction =
    if not CommandUriAction_instanceSet:
        CommandUriAction_instanceSet = true
        try:
            CommandUriAction_instanceValue = newCommandUriAction()
        except JException:
            CommandUriAction_instanceFailed = true
            raise
    elif CommandUriAction_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CommandUriAction")
    CommandUriAction_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCommandUriAction(this: CommandUriAction) =
    this.logUtil = LogUtil.getInstance()
    this.hashtable = StdUtil.getInstance().createHashtable()
    discard

proc initCommandUriAction*(this: CommandUriAction) =
    this.initFieldsCommandUriAction()

proc newCommandUriAction*(): CommandUriAction =
    result = jnewNamed(CommandUriAction(), "org.allbinary.content.CommandUriAction")
    initCommandUriAction(result)

proc getInstance*(t: typedesc[CommandUriAction]): CommandUriAction {.discardable.} =
        return CommandUriAction.instance

method add*(this: CommandUriAction, command: Command, url: string) {.base.} =
        this.hashtable.put(command, url)

method process*(this: CommandUriAction, command: Command) {.base.} =
        try:
            var intent: Intent = this.getIntent(command)
            ResourceUtil.getInstance().getContext().startActivity(intent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)

method getIntent*(this: CommandUriAction, command: Command): Intent {.base, discardable.} =
        var url: string = jCastString(this.hashtable.get(command))
        var uri: Uri = Uri.parse(url)
        var intent: Intent = newIntent(Intent.ACTION_VIEW, uri)
        return intent

when defined(jStaticCheck):
    proc jStaticCheckCommandUriAction() {.used.} =
        discard CommandUriAction.getInstance()
        discard CommandUriAction.instance


when defined(jClinits):
    proc jclinitCommandUriAction*() =
        discard CommandUriAction.instance


