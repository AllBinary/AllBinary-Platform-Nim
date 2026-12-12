#[
 
  AllBinary Open License Version 1
  Copyright (c) 2022 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
  
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import javax/microedition/lcdui/Command as CommandModule
export CommandModule
import javax/microedition/lcdui/CommandListener as CommandListenerModule
export CommandListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/displayable/screen/AboutCommandProcessor as AboutCommandProcessorModule
export AboutCommandProcessorModule

type
    WebCommandProcessor* = ref object of JObject
        logUtil*: LogUtil
        aboutCommandProcessor*: AboutCommandProcessor
        WEB_VIEW_ACTIVITY*: string
        list*: BasicArrayList

proc newWebCommandProcessor*(): WebCommandProcessor
proc getInstance*(t: typedesc[WebCommandProcessor]): WebCommandProcessor {.discardable.}
method process*(this: WebCommandProcessor, midletCommandListener: CommandListener, command: Command, canvas: Canvas) {.base.}

import android/content/Context as ContextModule
export ContextModule
import android/content/Intent as IntentModule
export IntentModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var WebCommandProcessor_instanceValue: WebCommandProcessor
var WebCommandProcessor_instanceSet = false
var WebCommandProcessor_instanceFailed = false
proc instance*(t: typedesc[WebCommandProcessor]): WebCommandProcessor =
    if not WebCommandProcessor_instanceSet:
        WebCommandProcessor_instanceSet = true
        try:
            WebCommandProcessor_instanceValue = newWebCommandProcessor()
        except JException:
            WebCommandProcessor_instanceFailed = true
            raise
    elif WebCommandProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WebCommandProcessor")
    WebCommandProcessor_instanceValue


# Java field initializers run after the base initializer
proc initFieldsWebCommandProcessor(this: WebCommandProcessor) =
    this.logUtil = LogUtil.getInstance()
    this.aboutCommandProcessor = AboutCommandProcessor.getInstance()
    this.WEB_VIEW_ACTIVITY = "org.allbinary.android.activity.WebViewActivity"
    this.list = newBasicArrayListD()
    discard

proc initWebCommandProcessor*(this: WebCommandProcessor) =
    this.initFieldsWebCommandProcessor()

proc newWebCommandProcessor*(): WebCommandProcessor =
    result = jnewNamed(WebCommandProcessor(), "org.allbinary.graphics.displayable.screen.WebCommandProcessor")
    initWebCommandProcessor(result)

proc getInstance*(t: typedesc[WebCommandProcessor]): WebCommandProcessor {.discardable.} =
        return WebCommandProcessor.instance

method process*(this: WebCommandProcessor, midletCommandListener: CommandListener, command: Command, canvas: Canvas) {.base.} =
        try:
            let context: Context = Context(JObject(this.aboutCommandProcessor.getContext()))
            let intent: Intent = newIntent(context, TsUtil.getInstance().getClassClassLoader(this).loadClass(this.WEB_VIEW_ACTIVITY))
            intent.putExtra(this.aboutCommandProcessor.URL, jCastString(this.list.removeAt(0)))
            intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            context.startActivity(intent)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "ClassNotFoundException"):
                let e = jexception
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "process", e)
            else:
                raise jcaught

when defined(jStaticCheck):
    proc jStaticCheckWebCommandProcessor() {.used.} =
        discard WebCommandProcessor.getInstance()
        discard WebCommandProcessor.instance


when defined(jClinits):
    proc jclinitWebCommandProcessor*() =
        discard WebCommandProcessor.instance


