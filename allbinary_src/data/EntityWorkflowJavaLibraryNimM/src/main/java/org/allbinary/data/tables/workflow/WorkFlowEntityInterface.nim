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
# package org.allbinary.data.tables.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule

type
    WorkFlowEntityInterface* = ref object of BasicDataTableInterface

proc newWorkFlowEntityInterface*(): WorkFlowEntityInterface = WorkFlowEntityInterface()

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


method get*(this: WorkFlowEntityInterface, storeName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method get*(this: WorkFlowEntityInterface, name: string, storeName: string): WorkFlowInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method delete*(this: WorkFlowEntityInterface, name: string, storeName: string) {.base.} =
        raise newJException("AbstractMethodError", "delete")

method insert*(this: WorkFlowEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: WorkFlowEntityInterface, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

