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
# package org.allbinary.logic.java.help

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/io/File as FileModule
export FileModule
import java/net/URI as URIModule
export URIModule
import java/net/URL as URLModule
export URLModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/java/help/Point as PointModule
export PointModule
import org/allbinary/logic/java/help/Dimension as DimensionModule
export DimensionModule

type
    JavaHelpUtil* = ref object of JObject
        logUtil*: LogUtil
        point*: Point
        dimension*: Dimension
        contextSensitiveHelpActionEvent*: ActionEvent
        commonStrings*: CommonStrings

proc newJavaHelpUtil*(): JavaHelpUtil
proc initJavaHelpUtil*(this: JavaHelpUtil)
proc getInstance*(t: typedesc[JavaHelpUtil]): JavaHelpUtil {.discardable.}
method getHelpSet*(this: JavaHelpUtil, filePath: string): HelpSet {.base, discardable.}
method getHelpSet*(this: JavaHelpUtil, url: URL): HelpSet {.base, discardable.}
method show*(this: JavaHelpUtil, helpSet: HelpSet) {.base.}
proc main*(t: typedesc[JavaHelpUtil], args: JArray[string])

import org/allbinary/logic/java/help/JLabel as JLabelModule
export JLabelModule

var JavaHelpUtil_instanceValue: JavaHelpUtil
var JavaHelpUtil_instanceSet = false
var JavaHelpUtil_instanceFailed = false
proc instance*(t: typedesc[JavaHelpUtil]): JavaHelpUtil =
    if not JavaHelpUtil_instanceSet:
        JavaHelpUtil_instanceSet = true
        try:
            JavaHelpUtil_instanceValue = newJavaHelpUtil()
        except JException:
            JavaHelpUtil_instanceFailed = true
            raise
    elif JavaHelpUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class JavaHelpUtil")
    JavaHelpUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsJavaHelpUtil(this: JavaHelpUtil) =
    this.logUtil = LogUtil.getInstance()
    this.point = newPoint(0, 0)
    this.dimension = newDimension(640, 480)
    this.contextSensitiveHelpActionEvent = newActionEvent(newJLabel(), ActionEvent.ACTION_FIRST, nil)
    this.commonStrings = CommonStrings.getInstance()
    discard

proc getInstance*(t: typedesc[JavaHelpUtil]): JavaHelpUtil {.discardable.} =
        return JavaHelpUtil.instance

proc initJavaHelpUtil*(this: JavaHelpUtil) =
        this.initFieldsJavaHelpUtil()
        discard

proc newJavaHelpUtil*(): JavaHelpUtil =
    result = jnewNamed(JavaHelpUtil(), "org.allbinary.logic.java.help.JavaHelpUtil")
    initJavaHelpUtil(result)

method getHelpSet*(this: JavaHelpUtil, filePath: string): HelpSet {.base, discardable.} =
        try:
            var helpSetURI: URI = newJFile(filePath).toURI()
            var helpSetURL: URL = helpSetURI.toURL()
            return this.getHelpSet(helpSetURL)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), "set", e)
            return nil

method getHelpSet*(this: JavaHelpUtil, url: URL): HelpSet {.base, discardable.} =
        try:
            return newHelpSet(nil, url)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), "set", e)
            return nil

method show*(this: JavaHelpUtil, helpSet: HelpSet) {.base.} =
        try:
            var helpBroker: HelpBroker = helpSet.createHelpBroker()
            helpBroker.setLocation(this.point)
            helpBroker.setSize(this.dimension)
            newDisplayHelpFromSource(helpBroker).actionPerformed(this.contextSensitiveHelpActionEvent)
            this.logUtil.putF("CSH Action", JavaHelpUtil.getInstance(), "show")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), "show", e)

proc main*(t: typedesc[JavaHelpUtil], args: JArray[string]) =
        try:
            var javaHelpUtil: JavaHelpUtil = JavaHelpUtil.getInstance()
            javaHelpUtil.show(javaHelpUtil.getHelpSet("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
        except CatchableError as jcaught:
            discard

when defined(jStaticCheck):
    proc jStaticCheckJavaHelpUtil() {.used.} =
        discard JavaHelpUtil.getInstance()
        JavaHelpUtil.main(default(JArray[string]))
        discard JavaHelpUtil.instance


when defined(jClinits):
    proc jclinitJavaHelpUtil*() =
        discard JavaHelpUtil.instance


