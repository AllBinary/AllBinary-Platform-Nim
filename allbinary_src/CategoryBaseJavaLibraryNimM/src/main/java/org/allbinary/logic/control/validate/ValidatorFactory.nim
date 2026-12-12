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
# package org.allbinary.logic.control.validate

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ValidatorFactory* = ref object of JObject

proc newValidatorFactory*(): ValidatorFactory
proc initValidatorFactory*(this: ValidatorFactory)



proc initValidatorFactory*(this: ValidatorFactory) =
        discard
        discard

proc newValidatorFactory*(): ValidatorFactory =
    result = jnewNamed(ValidatorFactory(), "org.allbinary.logic.control.validate.ValidatorFactory")
    initValidatorFactory(result)

