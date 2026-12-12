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
import android/app/PendingIntent as PendingIntentModule
export PendingIntentModule
import android/content/Context as ContextModule
export ContextModule
import android/os/Parcelable as ParcelableModule
export ParcelableModule

type
    NotificationBuilder* = ref object of JObject

proc newNotificationBuilder*(): NotificationBuilder
method build*(this: NotificationBuilder, context: Context, command: Command, message: string, integer: int32, pendingIntent: PendingIntent): Parcelable {.base, discardable.}

import org/allbinary/android/NullParcelable as NullParcelableModule
export NullParcelableModule

var NotificationBuilder_NULL_NOTIFICATION_BUILDERValue: NotificationBuilder
var NotificationBuilder_NULL_NOTIFICATION_BUILDERSet = false
var NotificationBuilder_NULL_NOTIFICATION_BUILDERFailed = false
proc NULL_NOTIFICATION_BUILDER*(t: typedesc[NotificationBuilder]): NotificationBuilder =
    if not NotificationBuilder_NULL_NOTIFICATION_BUILDERSet:
        NotificationBuilder_NULL_NOTIFICATION_BUILDERSet = true
        try:
            NotificationBuilder_NULL_NOTIFICATION_BUILDERValue = newNotificationBuilder()
        except JException:
            NotificationBuilder_NULL_NOTIFICATION_BUILDERFailed = true
            raise
    elif NotificationBuilder_NULL_NOTIFICATION_BUILDERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NotificationBuilder")
    NotificationBuilder_NULL_NOTIFICATION_BUILDERValue


proc initNotificationBuilder*(this: NotificationBuilder) =
    discard

proc newNotificationBuilder*(): NotificationBuilder =
    result = jnewNamed(NotificationBuilder(), "org.allbinary.content.NotificationBuilder")
    initNotificationBuilder(result)

method build*(this: NotificationBuilder, context: Context, command: Command, message: string, integer: int32, pendingIntent: PendingIntent): Parcelable {.base, discardable.} =
        return NullParcelable.NULL_PARCELABLEStatic

when defined(jStaticCheck):
    proc jStaticCheckNotificationBuilder() {.used.} =
        discard NotificationBuilder.NULL_NOTIFICATION_BUILDER


when defined(jClinits):
    proc jclinitNotificationBuilder*() =
        discard NotificationBuilder.NULL_NOTIFICATION_BUILDER


