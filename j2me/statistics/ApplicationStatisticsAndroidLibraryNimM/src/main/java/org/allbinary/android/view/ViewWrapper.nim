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
import android/view/View as ViewModule
export ViewModule
import org/allbinary/android/view/BaseViewWrapper as BaseViewWrapperModule
export BaseViewWrapperModule

type
    ViewWrapper* = ref object of BaseViewWrapper
        view*: View

proc newViewWrapper*(view: View): ViewWrapper
proc initViewWrapper*(this: ViewWrapper, view: View)
method invalidate*(this: ViewWrapper)
method postInvalidate*(this: ViewWrapper)



# Java field initializers run after the base initializer
proc initFieldsViewWrapper(this: ViewWrapper) =
    
    discard

proc initViewWrapper*(this: ViewWrapper, view: View) =
        initBaseViewWrapper(this)
        this.initFieldsViewWrapper()
        this.view = view

proc newViewWrapper*(view: View): ViewWrapper =
    result = jnewNamed(ViewWrapper(), "org.allbinary.android.view.ViewWrapper")
    initViewWrapper(result, view)

method invalidate*(this: ViewWrapper) =
        this.view.invalidate()

method postInvalidate*(this: ViewWrapper) =
        this.view.postInvalidate()

when declared(newViewWrapperHook1):
    newViewWrapperHook1 = proc (view: View): BaseViewWrapper = newViewWrapper(view)

