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
import java/lang/System as SystemModule
export SystemModule
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/lcdui/Command as CommandModule
export CommandModule
import org/allbinary/content/NotificationManager as NotificationManagerModule
export NotificationManagerModule

type
    NotificationUtil* = ref object of JObject
        notificationManager*: NotificationManager

proc newNotificationUtil*(): NotificationUtil
proc getInstance*(t: typedesc[NotificationUtil]): NotificationUtil {.discardable.}
method notify*(this: NotificationUtil, command: Command, resource: string, message: string) {.base.}

import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/content/Context as ContextModule
export ContextModule
import org/allbinary/content/CommandUriAction as CommandUriActionModule
export CommandUriActionModule
import org/allbinary/content/Intent as IntentModule
export IntentModule
import org/allbinary/content/Notification as NotificationModule
export NotificationModule
import org/allbinary/content/PendingIntent as PendingIntentModule
export PendingIntentModule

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
    this.notificationManager = NotificationManager(JObject(ResourceUtil.getInstance().getContext().getSystemService(Context.NOTIFICATION_SERVICE)))
    discard

proc initNotificationUtil*(this: NotificationUtil) =
    this.initFieldsNotificationUtil()

proc newNotificationUtil*(): NotificationUtil =
    result = jnewNamed(NotificationUtil(), "org.allbinary.content.NotificationUtil")
    initNotificationUtil(result)

proc getInstance*(t: typedesc[NotificationUtil]): NotificationUtil {.discardable.} =
        return NotificationUtil.SINGLETON

method notify*(this: NotificationUtil, command: Command, resource: string, message: string) {.base.} =
        var context: Context = ResourceUtil.getInstance().getContext()
        var intent: Intent = CommandUriAction.getInstance().getIntent(command)
        var integer: int32 = jUnboxInteger(ResourceUtil.getInstance().getResourceId(resource))
        var notification: Notification = newNotification(integer.intValue(), message, jCurrentTimeMillis())
        var pendingIntent: PendingIntent = PendingIntent.getActivity(context, 0, intent, 0)
        notification.setLatestEventInfo(context, command.getLabel(), message, pendingIntent)
        this.notificationManager.notify(TsUtil.getInstance().hashCode(command), notification)

when defined(jStaticCheck):
    proc jStaticCheckNotificationUtil() {.used.} =
        discard NotificationUtil.getInstance()
        discard NotificationUtil.SINGLETON


when defined(jClinits):
    proc jclinitNotificationUtil*() =
        discard NotificationUtil.SINGLETON


