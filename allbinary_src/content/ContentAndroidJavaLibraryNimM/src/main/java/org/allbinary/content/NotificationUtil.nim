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
# package org.allbinary.content

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/lcdui/Command as CommandModule
export CommandModule
import android/app/NotificationManager as NotificationManagerModule
export NotificationManagerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/content/NotificationBuilder as NotificationBuilderModule
export NotificationBuilderModule

type
    NotificationUtil* = ref object of JObject
        logUtil*: LogUtil
        notificationManager*: NotificationManager
        notificationBuilder*: NotificationBuilder

proc newNotificationUtil*(): NotificationUtil
proc initNotificationUtil*(this: NotificationUtil)
proc getInstance*(t: typedesc[NotificationUtil]): NotificationUtil {.discardable.}
method notify*(this: NotificationUtil, command: Command, resource: string, message: string) {.base.}

import android/app/PendingIntent as PendingIntentModule
export PendingIntentModule
import android/content/Context as ContextModule
export ContextModule
import android/content/Intent as IntentModule
export IntentModule
import org/allbinary/android/AndroidInfoFactory as AndroidInfoFactoryModule
export AndroidInfoFactoryModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/content/NotificationBuilderAPI23 as NotificationBuilderAPI23Module
export NotificationBuilderAPI23Module
import org/allbinary/content/CommandUriAction as CommandUriActionModule
export CommandUriActionModule

var NotificationUtil_SINGLETONValue: NotificationUtil
var NotificationUtil_SINGLETONSet = false
var NotificationUtil_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[NotificationUtil]): NotificationUtil =
    if not NotificationUtil_SINGLETONSet:
        NotificationUtil_SINGLETONSet = true
        try:
            NotificationUtil_SINGLETONValue = newNotificationUtil()
        except JException:
            NotificationUtil_SINGLETONFailed = true
            raise
    elif NotificationUtil_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NotificationUtil")
    NotificationUtil_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsNotificationUtil(this: NotificationUtil) =
    this.logUtil = LogUtil.getInstance()
    this.notificationManager = NotificationManager(JObject(ResourceUtil.getInstance().getContext().getSystemService(Context.NOTIFICATION_SERVICE)))
    
    discard

proc getInstance*(t: typedesc[NotificationUtil]): NotificationUtil {.discardable.} =
        return NotificationUtil.SINGLETON

proc initNotificationUtil*(this: NotificationUtil) =
        this.initFieldsNotificationUtil()
        let SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        if SDK_VERSION > 22:
            this.notificationBuilder = newNotificationBuilderAPI23()
            discard
        else:
            this.notificationBuilder = NotificationBuilder.NULL_NOTIFICATION_BUILDER

proc newNotificationUtil*(): NotificationUtil =
    result = jnewNamed(NotificationUtil(), "org.allbinary.content.NotificationUtil")
    initNotificationUtil(result)

method notify*(this: NotificationUtil, command: Command, resource: string, message: string) {.base.} =
        let context: Context = ResourceUtil.getInstance().getContext()
        let intent: Intent = CommandUriAction.getInstance().getIntent(command)
        let integer: int32 = jUnboxInteger(ResourceUtil.getInstance().getResourceId(resource))
        let FLAG_IMMUTABLE: int32 = 1'i32 shl 26
        let SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        let pendingIntent: PendingIntent = PendingIntent.getActivity(context, 0, intent, (if SDK_VERSION > 22: FLAG_IMMUTABLE else: 0))
        if (jIsNil(this.notificationBuilder)):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.NOT_IMPLEMENTED)
            return
        this.notificationBuilder.build(context, command, message, integer, pendingIntent)

when defined(jStaticCheck):
    proc jStaticCheckNotificationUtil() {.used.} =
        discard NotificationUtil.getInstance()
        discard NotificationUtil.SINGLETON


when defined(jClinits):
    proc jclinitNotificationUtil*() =
        discard NotificationUtil.SINGLETON


