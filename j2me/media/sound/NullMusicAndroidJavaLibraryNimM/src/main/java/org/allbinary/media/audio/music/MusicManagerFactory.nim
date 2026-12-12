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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/audio/music/MusicManager as MusicManagerModule
export MusicManagerModule

type
    MusicManagerFactory* = ref object of JObject

proc newMusicManagerFactory*(): MusicManagerFactory
proc createMusicManager*(t: typedesc[MusicManagerFactory], soundList: BasicArrayList): MusicManager {.discardable.}

import org/allbinary/media/audio/music/MusicService as MusicServiceModule
export MusicServiceModule


proc initMusicManagerFactory*(this: MusicManagerFactory) =
    discard

proc newMusicManagerFactory*(): MusicManagerFactory =
    result = jnewNamed(MusicManagerFactory(), "org.allbinary.media.audio.music.MusicManagerFactory")
    initMusicManagerFactory(result)

proc createMusicManager*(t: typedesc[MusicManagerFactory], soundList: BasicArrayList): MusicManager {.discardable.} =
        return newMusicManager("MusicService", soundList)

when defined(jStaticCheck):
    proc jStaticCheckMusicManagerFactory() {.used.} =
        discard MusicManagerFactory.createMusicManager(default(BasicArrayList))


