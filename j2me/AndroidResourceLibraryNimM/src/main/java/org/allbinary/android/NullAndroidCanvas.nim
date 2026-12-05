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
# package org.allbinary.android

{.warning[UnusedImport]: off.}
import allbinary_java
import android/graphics/Canvas as CanvasModule
export CanvasModule
import android/media/MediaPlayer as MediaPlayerModule
export MediaPlayerModule

type
    NullAndroidCanvas* = ref object of JObject

proc newNullAndroidCanvas*(): NullAndroidCanvas


var NullAndroidCanvas_NULL_CANVASValue: Canvas
var NullAndroidCanvas_NULL_CANVASSet = false
proc NULL_CANVAS*(t: typedesc[NullAndroidCanvas]): Canvas =
    if not NullAndroidCanvas_NULL_CANVASSet:
        NullAndroidCanvas_NULL_CANVASSet = true
        NullAndroidCanvas_NULL_CANVASValue = newCanvas()
    NullAndroidCanvas_NULL_CANVASValue

var NullAndroidCanvas_NULL_MEDIA_PLAYERValue: MediaPlayer
var NullAndroidCanvas_NULL_MEDIA_PLAYERSet = false
proc NULL_MEDIA_PLAYER*(t: typedesc[NullAndroidCanvas]): MediaPlayer =
    if not NullAndroidCanvas_NULL_MEDIA_PLAYERSet:
        NullAndroidCanvas_NULL_MEDIA_PLAYERSet = true
        NullAndroidCanvas_NULL_MEDIA_PLAYERValue = newMediaPlayer()
    NullAndroidCanvas_NULL_MEDIA_PLAYERValue


proc initNullAndroidCanvas*(this: NullAndroidCanvas) =
    discard

proc newNullAndroidCanvas*(): NullAndroidCanvas =
    result = NullAndroidCanvas()
    initNullAndroidCanvas(result)

when defined(jStaticCheck):
    proc jStaticCheckNullAndroidCanvas() {.used.} =
        discard NullAndroidCanvas.NULL_CANVAS
        discard NullAndroidCanvas.NULL_MEDIA_PLAYER


