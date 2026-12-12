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
import javax/microedition/rms/RecordStore as RecordStoreModule
export RecordStoreModule

type
    NullRecordStore* = ref object of RecordStore

proc newNullRecordStore*(): NullRecordStore


var NullRecordStore_NULL_RECORD_STOREStaticValue: NullRecordStore
var NullRecordStore_NULL_RECORD_STOREStaticSet = false
var NullRecordStore_NULL_RECORD_STOREStaticFailed = false
proc NULL_RECORD_STOREStatic*(t: typedesc[NullRecordStore]): NullRecordStore =
    if not NullRecordStore_NULL_RECORD_STOREStaticSet:
        NullRecordStore_NULL_RECORD_STOREStaticSet = true
        try:
            NullRecordStore_NULL_RECORD_STOREStaticValue = newNullRecordStore()
        except JException:
            NullRecordStore_NULL_RECORD_STOREStaticFailed = true
            raise
    elif NullRecordStore_NULL_RECORD_STOREStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullRecordStore")
    NullRecordStore_NULL_RECORD_STOREStaticValue
proc `NULL_RECORD_STOREStatic=`*(t: typedesc[NullRecordStore], value: NullRecordStore) =
    NullRecordStore_NULL_RECORD_STOREStaticSet = true
    NullRecordStore_NULL_RECORD_STOREStaticValue = value


proc initNullRecordStore*(this: NullRecordStore) =
    initRecordStore(this)

proc newNullRecordStore*(): NullRecordStore =
    result = jnewNamed(NullRecordStore(), "org.allbinary.game.configuration.persistance.NullRecordStore")
    initNullRecordStore(result)

when defined(jStaticCheck):
    proc jStaticCheckNullRecordStore() {.used.} =
        discard NullRecordStore.NULL_RECORD_STOREStatic


when defined(jClinits):
    proc jclinitNullRecordStore*() =
        discard NullRecordStore.NULL_RECORD_STOREStatic


when declared(newNullRecordStoreHook0):
    newNullRecordStoreHook0 = proc (): RecordStore = newNullRecordStore()

