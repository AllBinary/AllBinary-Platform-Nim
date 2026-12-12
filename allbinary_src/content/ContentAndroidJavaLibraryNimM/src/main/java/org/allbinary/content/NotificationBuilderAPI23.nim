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
import android/app/PendingIntent as PendingIntentModule
export PendingIntentModule
import android/content/Context as ContextModule
export ContextModule
import android/os/Parcelable as ParcelableModule
export ParcelableModule
import org/allbinary/content/NotificationBuilder as NotificationBuilderModule
export NotificationBuilderModule

type
    NotificationBuilderAPI23* = ref object of NotificationBuilder

proc newNotificationBuilderAPI23*(): NotificationBuilderAPI23
method build*(this: NotificationBuilderAPI23, context: Context, command: Command, message: string, integer: int32, pendingIntent: PendingIntent): Parcelable {.discardable.}

import android/app/Notification as NotificationModule
export NotificationModule
import android/app/Notification/Builder as BuilderModule
export BuilderModule


proc initNotificationBuilderAPI23*(this: NotificationBuilderAPI23) =
    initNotificationBuilder(this)

proc newNotificationBuilderAPI23*(): NotificationBuilderAPI23 =
    result = jnewNamed(NotificationBuilderAPI23(), "org.allbinary.content.NotificationBuilderAPI23")
    initNotificationBuilderAPI23(result)

method build*(this: NotificationBuilderAPI23, context: Context, command: Command, message: string, integer: int32, pendingIntent: PendingIntent): Parcelable {.discardable.} =
        let notification: Notification = newBuilder(context).setSmallIcon(integer.intValue()).setTicker(message).setWhen(jCurrentTimeMillis()).setContentTitle(command.getLabel()).setContentText(message).setContentIntent(pendingIntent).build()
        return notification

when declared(newNotificationBuilderAPI23Hook0):
    newNotificationBuilderAPI23Hook0 = proc (): NotificationBuilder = newNotificationBuilderAPI23()

