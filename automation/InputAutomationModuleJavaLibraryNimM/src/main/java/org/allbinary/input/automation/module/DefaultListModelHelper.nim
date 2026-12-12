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
# package org.allbinary.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/module/DefaultListModel as DefaultListModelModule
export DefaultListModelModule
import org/allbinary/input/automation/module/ListModel as ListModelModule
export ListModelModule

type
    DefaultListModelHelper* = ref object of JObject
        defaultListModel*: DefaultListModel
        vector*: BasicArrayList

proc newDefaultListModelHelper*(): DefaultListModelHelper
proc initDefaultListModelHelper*(this: DefaultListModelHelper)
method initDefaultModelList*(this: DefaultListModelHelper) {.base.}
method getListModel*(this: DefaultListModelHelper): ListModel {.base, discardable.}
method add*(this: DefaultListModelHelper, string: string) {.base.}
method remove*(this: DefaultListModelHelper, string: string) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsDefaultListModelHelper(this: DefaultListModelHelper) =
    
    
    discard

proc initDefaultListModelHelper*(this: DefaultListModelHelper) =
        this.initFieldsDefaultListModelHelper()
        this.vector = newBasicArrayListD()
        this.defaultListModel = newDefaultListModel()

proc newDefaultListModelHelper*(): DefaultListModelHelper =
    result = jnewNamed(DefaultListModelHelper(), "org.allbinary.input.automation.module.DefaultListModelHelper")
    initDefaultListModelHelper(result)

method initDefaultModelList*(this: DefaultListModelHelper) {.base.} =
        this.defaultListModel = newDefaultListModel()
        let size: int32 = this.vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var moduleName: string = jCastString(this.vector.get(index))
                this.defaultListModel.addElement(moduleName)

method getListModel*(this: DefaultListModelHelper): ListModel {.base, discardable.} =
        return ListModel(JObject(this.defaultListModel))

method add*(this: DefaultListModelHelper, string: string) {.base.} =
        this.vector.add(string)

method remove*(this: DefaultListModelHelper, string: string) {.base.} =
        this.vector.remove(string)

