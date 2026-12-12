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
# package org.allbinary.media.audio.music

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BaseMusicService* = ref object of JObject

proc newBaseMusicService*(): BaseMusicService



proc initBaseMusicService*(this: BaseMusicService) =
    discard

proc newBaseMusicService*(): BaseMusicService =
    result = jnewNamed(BaseMusicService(), "org.allbinary.media.audio.music.BaseMusicService")
    initBaseMusicService(result)

