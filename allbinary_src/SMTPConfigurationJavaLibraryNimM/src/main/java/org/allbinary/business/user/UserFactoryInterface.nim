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
# package org.allbinary.business.user

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/Serializable as SerializableModule
export SerializableModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    UserFactoryInterface* = ref object of Serializable

proc newUserFactoryInterface*(): UserFactoryInterface = UserFactoryInterface()



method getInstance*(this: UserFactoryInterface, hashMap: HashMap): UserInterface {.discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

