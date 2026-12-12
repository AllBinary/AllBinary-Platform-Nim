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
# package org.allbinary.android

{.warning[UnusedImport]: off.}
import allbinary_java
import android/os/Parcelable as ParcelableModule
export ParcelableModule
import android/os/Parcel as ParcelModule
export ParcelModule

type
    NullParcelable* = ref object of Parcelable

proc newNullParcelable*(): NullParcelable
method describeContents*(this: NullParcelable): int32 {.discardable.}
method writeToParcel*(this: NullParcelable, dest: Parcel, flags: int32)


var NullParcelable_NULL_PARCELABLEStaticValue: NullParcelable
var NullParcelable_NULL_PARCELABLEStaticSet = false
var NullParcelable_NULL_PARCELABLEStaticFailed = false
proc NULL_PARCELABLEStatic*(t: typedesc[NullParcelable]): NullParcelable =
    if not NullParcelable_NULL_PARCELABLEStaticSet:
        NullParcelable_NULL_PARCELABLEStaticSet = true
        try:
            NullParcelable_NULL_PARCELABLEStaticValue = newNullParcelable()
        except JException:
            NullParcelable_NULL_PARCELABLEStaticFailed = true
            raise
    elif NullParcelable_NULL_PARCELABLEStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullParcelable")
    NullParcelable_NULL_PARCELABLEStaticValue


proc initNullParcelable*(this: NullParcelable) =
    discard

proc newNullParcelable*(): NullParcelable =
    result = jnewNamed(NullParcelable(), "org.allbinary.android.NullParcelable")
    initNullParcelable(result)

method describeContents*(this: NullParcelable): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method writeToParcel*(this: NullParcelable, dest: Parcel, flags: int32) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullParcelable() {.used.} =
        discard NullParcelable.NULL_PARCELABLEStatic


when defined(jClinits):
    proc jclinitNullParcelable*() =
        discard NullParcelable.NULL_PARCELABLEStatic


