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
# package org.allbinary.logic.java

{.warning[UnusedImport]: off.}
import allbinary_java

#import org.omg.CosNaming.NamingContext;
type
    JNDIUtil* = ref object of JObject

proc newJNDIUtil*(): JNDIUtil



proc initJNDIUtil*(this: JNDIUtil) =
    discard

proc newJNDIUtil*(): JNDIUtil =
    result = jnewNamed(JNDIUtil(), "org.allbinary.logic.java.JNDIUtil")
    initJNDIUtil(result)

