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
# package org.allbinary.media.audio.music

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MusicStrings* = ref object of JObject
        SONG_EXTRA*: string
        LEFT_VOLUME*: string
        RIGHT_VOLUME*: string

proc newMusicStrings*(): MusicStrings
proc getInstance*(t: typedesc[MusicStrings]): MusicStrings {.discardable.}


var MusicStrings_instanceValue: MusicStrings
var MusicStrings_instanceSet = false
var MusicStrings_instanceFailed = false
proc instance*(t: typedesc[MusicStrings]): MusicStrings =
    if not MusicStrings_instanceSet:
        MusicStrings_instanceSet = true
        try:
            MusicStrings_instanceValue = newMusicStrings()
        except JException:
            MusicStrings_instanceFailed = true
            raise
    elif MusicStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MusicStrings")
    MusicStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsMusicStrings(this: MusicStrings) =
    this.SONG_EXTRA = "SONG"
    this.LEFT_VOLUME = "LEFT_VOLUME"
    this.RIGHT_VOLUME = "RIGHT_VOLUME"
    discard

proc initMusicStrings*(this: MusicStrings) =
    this.initFieldsMusicStrings()

proc newMusicStrings*(): MusicStrings =
    result = jnewNamed(MusicStrings(), "org.allbinary.media.audio.music.MusicStrings")
    initMusicStrings(result)

proc getInstance*(t: typedesc[MusicStrings]): MusicStrings {.discardable.} =
        return MusicStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckMusicStrings() {.used.} =
        discard MusicStrings.getInstance()
        discard MusicStrings.instance


when defined(jClinits):
    proc jclinitMusicStrings*() =
        discard MusicStrings.instance


