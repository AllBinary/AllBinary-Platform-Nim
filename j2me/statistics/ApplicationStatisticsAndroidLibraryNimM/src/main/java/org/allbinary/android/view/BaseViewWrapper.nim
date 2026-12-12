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
# package org.allbinary.android.view

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BaseViewWrapper* = ref object of JObject

proc newBaseViewWrapper*(): BaseViewWrapper
method invalidate*(this: BaseViewWrapper) {.base.}
method postInvalidate*(this: BaseViewWrapper) {.base.}


var BaseViewWrapper_NULL_VIEW_WRAPPERValue: BaseViewWrapper
var BaseViewWrapper_NULL_VIEW_WRAPPERSet = false
var BaseViewWrapper_NULL_VIEW_WRAPPERFailed = false
proc NULL_VIEW_WRAPPER*(t: typedesc[BaseViewWrapper]): BaseViewWrapper =
    if not BaseViewWrapper_NULL_VIEW_WRAPPERSet:
        BaseViewWrapper_NULL_VIEW_WRAPPERSet = true
        try:
            BaseViewWrapper_NULL_VIEW_WRAPPERValue = newBaseViewWrapper()
        except JException:
            BaseViewWrapper_NULL_VIEW_WRAPPERFailed = true
            raise
    elif BaseViewWrapper_NULL_VIEW_WRAPPERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BaseViewWrapper")
    BaseViewWrapper_NULL_VIEW_WRAPPERValue


proc initBaseViewWrapper*(this: BaseViewWrapper) =
    discard

proc newBaseViewWrapper*(): BaseViewWrapper =
    result = jnewNamed(BaseViewWrapper(), "org.allbinary.android.view.BaseViewWrapper")
    initBaseViewWrapper(result)

method invalidate*(this: BaseViewWrapper) {.base.} =
        discard

method postInvalidate*(this: BaseViewWrapper) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckBaseViewWrapper() {.used.} =
        discard BaseViewWrapper.NULL_VIEW_WRAPPER


when defined(jClinits):
    proc jclinitBaseViewWrapper*() =
        discard BaseViewWrapper.NULL_VIEW_WRAPPER


