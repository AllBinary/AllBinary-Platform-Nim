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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformInfoProperties* = ref object of JObject
        name*: string
        label*: string
        description*: string
        objectFileName*: string
        objectConfigFileName*: string
        templateFileName*: string

proc newTransformInfoProperties*(name: string, label: string, description: string, objectFileName: string, objectConfigFileName: string, templateFileName: string): TransformInfoProperties
proc initTransformInfoProperties*(this: TransformInfoProperties, name: string, label: string, description: string, objectFileName: string, objectConfigFileName: string, templateFileName: string)
method setName*(this: TransformInfoProperties, value: string) {.base.}
method setDescription*(this: TransformInfoProperties, value: string) {.base.}
method setViewFile*(this: TransformInfoProperties, value: string) {.base.}
method setTemplateFile*(this: TransformInfoProperties, value: string) {.base.}
method setObjectConfigFile*(this: TransformInfoProperties, value: string) {.base.}
method getName*(this: TransformInfoProperties): string {.base, discardable.}
method getLabel*(this: TransformInfoProperties): string {.base, discardable.}
method getDescription*(this: TransformInfoProperties): string {.base, discardable.}
method getViewFile*(this: TransformInfoProperties): string {.base, discardable.}
method getTemplateFile*(this: TransformInfoProperties): string {.base, discardable.}
method getObjectConfigFile*(this: TransformInfoProperties): string {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsTransformInfoProperties(this: TransformInfoProperties) =
    
    
    
    
    
    
    discard

proc initTransformInfoProperties*(this: TransformInfoProperties, name: string, label: string, description: string, objectFileName: string, objectConfigFileName: string, templateFileName: string) =
        this.initFieldsTransformInfoProperties()
        this.name = name
        this.label = label
        this.description = description
        this.objectFileName = objectFileName
        this.templateFileName = templateFileName
        this.objectConfigFileName = objectConfigFileName

proc newTransformInfoProperties*(name: string, label: string, description: string, objectFileName: string, objectConfigFileName: string, templateFileName: string): TransformInfoProperties =
    result = jnewNamed(TransformInfoProperties(), "org.allbinary.logic.visual.transform.info.TransformInfoProperties")
    initTransformInfoProperties(result, name, label, description, objectFileName, objectConfigFileName, templateFileName)

method setName*(this: TransformInfoProperties, value: string) {.base.} =
        this.name = value

method setDescription*(this: TransformInfoProperties, value: string) {.base.} =
        this.description = value

method setViewFile*(this: TransformInfoProperties, value: string) {.base.} =
        this.objectFileName = value

method setTemplateFile*(this: TransformInfoProperties, value: string) {.base.} =
        this.templateFileName = value

method setObjectConfigFile*(this: TransformInfoProperties, value: string) {.base.} =
        this.objectConfigFileName = value

method getName*(this: TransformInfoProperties): string {.base, discardable.} =
        return this.name

method getLabel*(this: TransformInfoProperties): string {.base, discardable.} =
        return this.label

method getDescription*(this: TransformInfoProperties): string {.base, discardable.} =
        return this.description

method getViewFile*(this: TransformInfoProperties): string {.base, discardable.} =
        return this.objectFileName

method getTemplateFile*(this: TransformInfoProperties): string {.base, discardable.} =
        return this.templateFileName

method getObjectConfigFile*(this: TransformInfoProperties): string {.base, discardable.} =
        return this.objectConfigFileName

