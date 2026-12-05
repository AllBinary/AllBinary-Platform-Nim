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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import admin/taghelpers/BasicTableInterface as BasicTableInterfaceModule
export BasicTableInterfaceModule
import admin/taghelpers/ModifyTableInterface as ModifyTableInterfaceModule
export ModifyTableInterfaceModule

type
    TableInterface* = ref object of BasicTableInterface

converter jAsModifyTableInterface*(value: TableInterface): ModifyTableInterface = cast[ModifyTableInterface](value)
proc newTableInterface*(): TableInterface = TableInterface()



