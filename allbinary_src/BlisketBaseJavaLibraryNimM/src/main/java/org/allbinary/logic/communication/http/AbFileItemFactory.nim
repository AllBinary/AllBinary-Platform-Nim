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
# package org.allbinary.logic.communication.http

{.warning[UnusedImport]: off.}
import allbinary_java
import org/apache/commons/fileupload/DefaultFileItemFactory as DefaultFileItemFactoryModule
export DefaultFileItemFactoryModule

type
    AbFileItemFactory* = ref object of DefaultFileItemFactory

proc newAbFileItemFactory*(): AbFileItemFactory
proc initAbFileItemFactory*(this: AbFileItemFactory)



proc initAbFileItemFactory*(this: AbFileItemFactory) =
        when declared(initDefaultFileItemFactory): initDefaultFileItemFactory(this)

proc newAbFileItemFactory*(): AbFileItemFactory =
    result = jnewNamed(AbFileItemFactory(), "org.allbinary.logic.communication.http.AbFileItemFactory")
    initAbFileItemFactory(result)

when declared(newAbFileItemFactoryHook0):
    newAbFileItemFactoryHook0 = proc (): DefaultFileItemFactory = newAbFileItemFactory()

