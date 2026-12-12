# Generated Code Do Not Modify
# package org.allbinary.android

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import android/content/Context as ContextModule
export ContextModule
import android/view/View as ViewModule
export ViewModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/android/MakeToast as MakeToastModule
export MakeToastModule

type
    ToastUtil* = ref object of JObject
        logUtil*: LogUtil

proc newToastUtil*(): ToastUtil
proc getInstance*(t: typedesc[ToastUtil]): ToastUtil {.discardable.}
method makeToast*(this: ToastUtil, view: View, context: Context, message: string, time: int32) {.base.}

import android/widget/Toast as ToastModule
export ToastModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var ToastUtil_instanceValue: ToastUtil
var ToastUtil_instanceSet = false
var ToastUtil_instanceFailed = false
proc instance*(t: typedesc[ToastUtil]): ToastUtil =
    if not ToastUtil_instanceSet:
        ToastUtil_instanceSet = true
        try:
            ToastUtil_instanceValue = newToastUtil()
        except JException:
            ToastUtil_instanceFailed = true
            raise
    elif ToastUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ToastUtil")
    ToastUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsToastUtil(this: ToastUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initToastUtil*(this: ToastUtil) =
    this.initFieldsToastUtil()

proc newToastUtil*(): ToastUtil =
    result = jnewNamed(ToastUtil(), "org.allbinary.android.ToastUtil")
    initToastUtil(result)

proc getInstance*(t: typedesc[ToastUtil]): ToastUtil {.discardable.} =
        return ToastUtil.instance

method makeToast*(this: ToastUtil, view: View, context: Context, message: string, time: int32) {.base.} =
        view.post(newMakeToast(context, message, time))

when defined(jStaticCheck):
    proc jStaticCheckToastUtil() {.used.} =
        discard ToastUtil.getInstance()
        discard ToastUtil.instance


when defined(jClinits):
    proc jclinitToastUtil*() =
        discard ToastUtil.instance


