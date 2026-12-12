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
# package org.allbinary.android.input.api3

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    HideVirtualKeyboardRunnable* = ref object of Runnable
        logUtil*: LogUtil
        activity*: Activity

proc newHideVirtualKeyboardRunnable*(activity: Activity): HideVirtualKeyboardRunnable
proc initHideVirtualKeyboardRunnable*(this: HideVirtualKeyboardRunnable, activity: Activity)
method run*(this: HideVirtualKeyboardRunnable)

import android/content/Context as ContextModule
export ContextModule
import android/os/IBinder as IBinderModule
export IBinderModule
import android/view/View as ViewModule
export ViewModule
import android/view/inputmethod/InputMethodManager as InputMethodManagerModule
export InputMethodManagerModule
import org/allbinary/android/activity/ViewCompositeInterface as ViewCompositeInterfaceModule
export ViewCompositeInterfaceModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsHideVirtualKeyboardRunnable(this: HideVirtualKeyboardRunnable) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initHideVirtualKeyboardRunnable*(this: HideVirtualKeyboardRunnable, activity: Activity) =
        this.initFieldsHideVirtualKeyboardRunnable()
        this.activity = activity

proc newHideVirtualKeyboardRunnable*(activity: Activity): HideVirtualKeyboardRunnable =
    result = jnewNamed(HideVirtualKeyboardRunnable(), "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable")
    initHideVirtualKeyboardRunnable(result, activity)

method run*(this: HideVirtualKeyboardRunnable) =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            let inputMethodManager: InputMethodManager = InputMethodManager(JObject(this.activity.getSystemService(Context.INPUT_METHOD_SERVICE)))
            let viewCompositeInterface: ViewCompositeInterface = ViewCompositeInterface(JObject(this.activity))
            if (jIsNil(viewCompositeInterface)):
                ForcedLogUtil.log("Activity Null", this)
            let view: View = viewCompositeInterface.getView()
            if (jIsNil(view.getWindowToken())):
                this.logUtil.putF("Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", this, commonStrings.RUN)
                return
            let token: IBinder = view.getWindowToken()
            inputMethodManager.hideSoftInputFromWindow(token, 0)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

