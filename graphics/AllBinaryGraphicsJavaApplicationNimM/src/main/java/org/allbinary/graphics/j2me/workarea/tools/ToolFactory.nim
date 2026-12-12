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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicsItemInterfaceFactoryInterface as GraphicsItemInterfaceFactoryInterfaceModule
export GraphicsItemInterfaceFactoryInterfaceModule

type
    ToolFactory* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        selectedTool*: GraphicsItemInterfaceFactoryInterface
        tool*: string
        SELECTED_LABEL*: string

proc newToolFactory*(): ToolFactory
proc getInstance*(t: typedesc[ToolFactory]): ToolFactory {.discardable.}
method setSelectedTool*(this: ToolFactory, tool: string) {.base.}
method getSelectedToolFactory*(this: ToolFactory): GraphicsItemInterfaceFactoryInterface {.base, discardable.}

import org/allbinary/graphics/j2me/StatusFactory as StatusFactoryModule
export StatusFactoryModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemFactory as GraphicItemFactoryModule
export GraphicItemFactoryModule

var ToolFactory_instanceValue: ToolFactory
var ToolFactory_instanceSet = false
var ToolFactory_instanceFailed = false
proc instance*(t: typedesc[ToolFactory]): ToolFactory =
    if not ToolFactory_instanceSet:
        ToolFactory_instanceSet = true
        try:
            ToolFactory_instanceValue = newToolFactory()
        except JException:
            ToolFactory_instanceFailed = true
            raise
    elif ToolFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ToolFactory")
    ToolFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsToolFactory(this: ToolFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.selectedTool = nil
    this.tool = ""
    this.SELECTED_LABEL = "Selected: "
    discard

proc initToolFactory*(this: ToolFactory) =
    this.initFieldsToolFactory()

proc newToolFactory*(): ToolFactory =
    result = jnewNamed(ToolFactory(), "org.allbinary.graphics.j2me.workarea.tools.ToolFactory")
    initToolFactory(result)

proc getInstance*(t: typedesc[ToolFactory]): ToolFactory {.discardable.} =
        return ToolFactory.instance

method setSelectedTool*(this: ToolFactory, tool: string) {.base.} =
        try:
            StatusFactory.getInstance().setStatus(jstr(this.SELECTED_LABEL) & jstr(tool))
            this.tool = tool
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setSelectionTool", e)

method getSelectedToolFactory*(this: ToolFactory): GraphicsItemInterfaceFactoryInterface {.base, discardable.} =
        StatusFactory.getInstance().setStatus(jstr("Tool In Use: ") & jstr(this.tool))
        if (not jIsNil(this.tool)):
            this.selectedTool = GraphicItemFactory.getInstance().getInstance(this.tool)
            this.logUtil.putF(jstr("New Tool: ") & jstr(this.selectedTool), this, "getSelectedToolFactory")
            return this.selectedTool
        else:
            return nil

when defined(jStaticCheck):
    proc jStaticCheckToolFactory() {.used.} =
        discard ToolFactory.getInstance()
        discard ToolFactory.instance


when defined(jClinits):
    proc jclinitToolFactory*() =
        discard ToolFactory.instance


