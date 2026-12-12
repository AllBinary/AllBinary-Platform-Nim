#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/rms/RecordComparator as RecordComparatorModule
export RecordComparatorModule

type
    NullRecordComparator* = ref object of RecordComparator

proc newNullRecordComparator*(): NullRecordComparator
method compare*(this: NullRecordComparator, rec1: JArray[int8], rec2: JArray[int8]): int32 {.discardable.}


var NullRecordComparator_NULL_RECORD_COMPARATORStaticValue: NullRecordComparator
var NullRecordComparator_NULL_RECORD_COMPARATORStaticSet = false
var NullRecordComparator_NULL_RECORD_COMPARATORStaticFailed = false
proc NULL_RECORD_COMPARATORStatic*(t: typedesc[NullRecordComparator]): NullRecordComparator =
    if not NullRecordComparator_NULL_RECORD_COMPARATORStaticSet:
        NullRecordComparator_NULL_RECORD_COMPARATORStaticSet = true
        try:
            NullRecordComparator_NULL_RECORD_COMPARATORStaticValue = newNullRecordComparator()
        except JException:
            NullRecordComparator_NULL_RECORD_COMPARATORStaticFailed = true
            raise
    elif NullRecordComparator_NULL_RECORD_COMPARATORStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullRecordComparator")
    NullRecordComparator_NULL_RECORD_COMPARATORStaticValue


proc initNullRecordComparator*(this: NullRecordComparator) =
    discard

proc newNullRecordComparator*(): NullRecordComparator =
    result = jnewNamed(NullRecordComparator(), "org.allbinary.game.configuration.persistance.NullRecordComparator")
    initNullRecordComparator(result)

method compare*(this: NullRecordComparator, rec1: JArray[int8], rec2: JArray[int8]): int32 {.discardable.} =
        return 0

when defined(jStaticCheck):
    proc jStaticCheckNullRecordComparator() {.used.} =
        discard NullRecordComparator.NULL_RECORD_COMPARATORStatic


when defined(jClinits):
    proc jclinitNullRecordComparator*() =
        discard NullRecordComparator.NULL_RECORD_COMPARATORStatic


