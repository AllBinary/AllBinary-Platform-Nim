#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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
import org/allbinary/media/audio/music/BaseMusicService as BaseMusicServiceModule
export BaseMusicServiceModule

type
    MusicService* = ref object of BaseMusicService

proc newMusicService*(): MusicService



proc initMusicService*(this: MusicService) =
    initBaseMusicService(this)

proc newMusicService*(): MusicService =
    result = jnewNamed(MusicService(), "org.allbinary.media.audio.music.MusicService")
    initMusicService(result)

when declared(newMusicServiceHook0):
    newMusicServiceHook0 = proc (): BaseMusicService = newMusicService()

