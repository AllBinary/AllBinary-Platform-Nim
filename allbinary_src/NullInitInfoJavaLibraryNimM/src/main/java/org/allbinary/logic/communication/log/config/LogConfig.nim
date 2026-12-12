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
# package org.allbinary.logic.communication.log.config

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    LogConfig* = ref object of JObject
        isEnabled*: bool
        name*: string
        description*: string
        path*: string
        fileName*: string

proc newLogConfig*(aName: string, aDescription: string, aPath: string, aFileName: string): LogConfig
proc newLogConfig*(node: Node): LogConfig
proc initLogConfig*(this: LogConfig, aName: string, aDescription: string, aPath: string, aFileName: string)
proc initLogConfig*(this: LogConfig, node: Node)
method getName*(this: LogConfig): string {.base, discardable.}
method isEnabled*(this: LogConfig): bool {.base, discardable.}
method enable*(this: LogConfig) {.base.}
method disable*(this: LogConfig) {.base.}
method getDescription*(this: LogConfig): string {.base, discardable.}
method getFileName*(this: LogConfig): string {.base, discardable.}
method setName*(this: LogConfig, value: string) {.base.}
method setDescription*(this: LogConfig, value: string) {.base.}
method setPath*(this: LogConfig, value: string) {.base.}
method setFileName*(this: LogConfig, value: string) {.base.}
method getTypeVector*(this: LogConfig): BasicArrayList {.base, discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/java/bool/BooleanUtil as BooleanUtilModule
export BooleanUtilModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/communication/log/config/LogConfigData as LogConfigDataModule
export LogConfigDataModule


# Java field initializers run after the base initializer
proc initFieldsLogConfig(this: LogConfig) =
    
    
    
    
    
    discard

proc initLogConfig*(this: LogConfig, aName: string, aDescription: string, aPath: string, aFileName: string) =
        this.initFieldsLogConfig()
        this.isEnabled = false
        this.name = aName
        this.description = aDescription
        this.path = aPath
        this.fileName = aFileName

proc newLogConfig*(aName: string, aDescription: string, aPath: string, aFileName: string): LogConfig =
    result = jnewNamed(LogConfig(), "org.allbinary.logic.communication.log.config.LogConfig")
    initLogConfig(result, aName, aDescription, aPath, aFileName)

proc initLogConfig*(this: LogConfig, node: Node) =
        this.initFieldsLogConfig()
        var enabledValueNode: Node = DomSearchHelper.getNode(EntryData.getInstance().ENABLE, node.getChildNodes())
        var isEnabledString: string = DomNodeHelper.getTextNodeValue(enabledValueNode)
        this.isEnabled = BooleanUtil.getInstance().getFromString(isEnabledString)
        var logConfigData: LogConfigData = LogConfigData.getInstance()
        var nameValueNode: Node = DomSearchHelper.getNode(logConfigData.NAME, node.getChildNodes())
        this.name = DomNodeHelper.getTextNodeValue(nameValueNode)
        var descriptionValueNode: Node = DomSearchHelper.getNode(logConfigData.DESCRIPTION, node.getChildNodes())
        this.description = DomNodeHelper.getTextNodeValue(descriptionValueNode)
        var fileValueNode: Node = DomSearchHelper.getNode(logConfigData.FILE, node.getChildNodes())
        this.fileName = DomNodeHelper.getTextNodeValue(fileValueNode)

proc newLogConfig*(node: Node): LogConfig =
    result = jnewNamed(LogConfig(), "org.allbinary.logic.communication.log.config.LogConfig")
    initLogConfig(result, node)

method getName*(this: LogConfig): string {.base, discardable.} =
        return this.name

method isEnabled*(this: LogConfig): bool {.base, discardable.} =
        return this.isEnabled

method enable*(this: LogConfig) {.base.} =
        this.isEnabled = true

method disable*(this: LogConfig) {.base.} =
        this.isEnabled = false

method getDescription*(this: LogConfig): string {.base, discardable.} =
        return this.description

method getFileName*(this: LogConfig): string {.base, discardable.} =
        return this.fileName

method setName*(this: LogConfig, value: string) {.base.} =
        this.name = value

method setDescription*(this: LogConfig, value: string) {.base.} =
        this.description = value

method setPath*(this: LogConfig, value: string) {.base.} =
        this.path = value

method setFileName*(this: LogConfig, value: string) {.base.} =
        this.fileName = value

method getTypeVector*(this: LogConfig): BasicArrayList {.base, discardable.} =
        var logKeyVector: BasicArrayList = newBasicArrayListD()
        return logKeyVector

