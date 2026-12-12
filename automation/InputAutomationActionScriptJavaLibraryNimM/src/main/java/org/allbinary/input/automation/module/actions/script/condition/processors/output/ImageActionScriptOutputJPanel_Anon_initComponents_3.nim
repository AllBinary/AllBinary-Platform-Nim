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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ImageActionScriptOutputJPanel_Anon_initComponents_3* = ref object of AbstractListModel
        strings*: JArray[string]

proc newImageActionScriptOutputJPanel_Anon_initComponents_3*(): ImageActionScriptOutputJPanel_Anon_initComponents_3
proc initImageActionScriptOutputJPanel_Anon_initComponents_3*(this: ImageActionScriptOutputJPanel_Anon_initComponents_3)
method getSize*(this: ImageActionScriptOutputJPanel_Anon_initComponents_3): int32 {.discardable.}
method getElementAt*(this: ImageActionScriptOutputJPanel_Anon_initComponents_3, i: int32): JObject {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsImageActionScriptOutputJPanel_Anon_initComponents_3(this: ImageActionScriptOutputJPanel_Anon_initComponents_3) =
    
    discard

proc initImageActionScriptOutputJPanel_Anon_initComponents_3*(this: ImageActionScriptOutputJPanel_Anon_initComponents_3) =
        when declared(initAbstractListModel): initAbstractListModel(this)
        this.initFieldsImageActionScriptOutputJPanel_Anon_initComponents_3()
        this.strings = newJArrayFrom[string](["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"])

proc newImageActionScriptOutputJPanel_Anon_initComponents_3*(): ImageActionScriptOutputJPanel_Anon_initComponents_3 =
    result = jnewNamed(ImageActionScriptOutputJPanel_Anon_initComponents_3(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel_Anon_initComponents_3")
    initImageActionScriptOutputJPanel_Anon_initComponents_3(result)

method getSize*(this: ImageActionScriptOutputJPanel_Anon_initComponents_3): int32 {.discardable.} =
        return this.strings.length

method getElementAt*(this: ImageActionScriptOutputJPanel_Anon_initComponents_3, i: int32): JObject {.discardable.} =
        return this.strings[i]

when declared(newImageActionScriptOutputJPanel_Anon_initComponents_3Hook0):
    newImageActionScriptOutputJPanel_Anon_initComponents_3Hook0 = proc (): AbstractListModel = newImageActionScriptOutputJPanel_Anon_initComponents_3()

