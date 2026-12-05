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
# package org.allbinary.android.activity

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import org/allbinary/android/activity/ProgressActivityInterface as ProgressActivityInterfaceModule
export ProgressActivityInterfaceModule

type
    NullProgressActivity* = ref object of ProgressActivityInterface

proc newNullProgressActivity*(): NullProgressActivity
method runOnUiThread*(this: NullProgressActivity, action: Runnable)
method onDismissTitleProgressBar*(this: NullProgressActivity)
method onShowTitleProgressBar*(this: NullProgressActivity, value: int32, indeterminate: bool)
method onTitleProgressBarSetProgress*(this: NullProgressActivity, value: int32)


var NullProgressActivity_NULL_PROGRESS_ACTIVITYStaticValue: NullProgressActivity
var NullProgressActivity_NULL_PROGRESS_ACTIVITYStaticSet = false
proc NULL_PROGRESS_ACTIVITYStatic*(t: typedesc[NullProgressActivity]): NullProgressActivity =
    if not NullProgressActivity_NULL_PROGRESS_ACTIVITYStaticSet:
        NullProgressActivity_NULL_PROGRESS_ACTIVITYStaticSet = true
        NullProgressActivity_NULL_PROGRESS_ACTIVITYStaticValue = newNullProgressActivity()
    NullProgressActivity_NULL_PROGRESS_ACTIVITYStaticValue


proc initNullProgressActivity*(this: NullProgressActivity) =
    discard

proc newNullProgressActivity*(): NullProgressActivity =
    result = NullProgressActivity()
    initNullProgressActivity(result)

method runOnUiThread*(this: NullProgressActivity, action: Runnable) =
        discard

method onDismissTitleProgressBar*(this: NullProgressActivity) =
        discard

method onShowTitleProgressBar*(this: NullProgressActivity, value: int32, indeterminate: bool) =
        discard

method onTitleProgressBarSetProgress*(this: NullProgressActivity, value: int32) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullProgressActivity() {.used.} =
        discard NullProgressActivity.NULL_PROGRESS_ACTIVITYStatic


