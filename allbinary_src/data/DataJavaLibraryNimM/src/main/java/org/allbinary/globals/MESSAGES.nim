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
# package org.allbinary.globals

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MESSAGES* = ref object of JObject

proc newMESSAGES*(): MESSAGES
proc initMESSAGES*(this: MESSAGES)

var MESSAGES_CONTACTADMINValue: string
var MESSAGES_CONTACTADMINSet = false
var MESSAGES_CONTACTADMINFailed = false
proc CONTACTADMIN*(t: typedesc[MESSAGES]): string =
    if not MESSAGES_CONTACTADMINSet:
        MESSAGES_CONTACTADMINSet = true
        try:
            MESSAGES_CONTACTADMINValue = "Please contact the administrator."
        except JException:
            MESSAGES_CONTACTADMINFailed = true
            raise
    elif MESSAGES_CONTACTADMINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MESSAGES")
    MESSAGES_CONTACTADMINValue
proc `CONTACTADMIN=`*(t: typedesc[MESSAGES], value: string) =
    MESSAGES_CONTACTADMINSet = true
    MESSAGES_CONTACTADMINValue = value



proc initMESSAGES*(this: MESSAGES) =
        discard
        discard

proc newMESSAGES*(): MESSAGES =
    result = jnewNamed(MESSAGES(), "org.allbinary.globals.MESSAGES")
    initMESSAGES(result)

