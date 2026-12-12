# Generated Code Do Not Modify
# package org.allbinary.android

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import android/content/Context as ContextModule
export ContextModule

#A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
type
    MakeToast* = ref object of Runnable
        context*: Context
        string*: string
        time*: int32

proc newMakeToast*(context: Context, string: string, time: int32): MakeToast
proc initMakeToast*(this: MakeToast, context: Context, string: string, time: int32)
method run*(this: MakeToast)

import android/widget/Toast as ToastModule
export ToastModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsMakeToast(this: MakeToast) =
    
    
    
    discard

proc initMakeToast*(this: MakeToast, context: Context, string: string, time: int32) =
        this.initFieldsMakeToast()
        this.context = context
        this.string = string
        this.time = time

proc newMakeToast*(context: Context, string: string, time: int32): MakeToast =
    result = jnewNamed(MakeToast(), "org.allbinary.android.MakeToast")
    initMakeToast(result, context, string, time)

method run*(this: MakeToast) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            Toast.makeText(this.context, this.string, this.time).show()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

