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
# package org.allbinary.input.automation.module.game.skill

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GameSkillType* = ref object of JObject
        SPELL_GAME_SKILL_TYPE*: string
        name*: string

proc newGameSkillType*(name: string): GameSkillType
proc initGameSkillType*(this: GameSkillType, name: string)
method getName*(this: GameSkillType): string {.base, discardable.}
method setName*(this: GameSkillType, name: string) {.base.}
method toString*(this: GameSkillType): string {.discardable.}


var GameSkillType_MANAValue: GameSkillType
var GameSkillType_MANASet = false
proc MANA*(t: typedesc[GameSkillType]): GameSkillType =
    if not GameSkillType_MANASet:
        GameSkillType_MANASet = true
        GameSkillType_MANAValue = newGameSkillType("Mana")
    GameSkillType_MANAValue
proc `MANA=`*(t: typedesc[GameSkillType], value: GameSkillType) =
    GameSkillType_MANASet = true
    GameSkillType_MANAValue = value

var GameSkillType_REPLENISHValue: GameSkillType
var GameSkillType_REPLENISHSet = false
proc REPLENISH*(t: typedesc[GameSkillType]): GameSkillType =
    if not GameSkillType_REPLENISHSet:
        GameSkillType_REPLENISHSet = true
        GameSkillType_REPLENISHValue = newGameSkillType("Replenish")
    GameSkillType_REPLENISHValue
proc `REPLENISH=`*(t: typedesc[GameSkillType], value: GameSkillType) =
    GameSkillType_REPLENISHSet = true
    GameSkillType_REPLENISHValue = value

var GameSkillType_TIMEDValue: GameSkillType
var GameSkillType_TIMEDSet = false
proc TIMED*(t: typedesc[GameSkillType]): GameSkillType =
    if not GameSkillType_TIMEDSet:
        GameSkillType_TIMEDSet = true
        GameSkillType_TIMEDValue = newGameSkillType("Timed")
    GameSkillType_TIMEDValue
proc `TIMED=`*(t: typedesc[GameSkillType], value: GameSkillType) =
    GameSkillType_TIMEDSet = true
    GameSkillType_TIMEDValue = value

var GameSkillType_ATTACKValue: GameSkillType
var GameSkillType_ATTACKSet = false
proc ATTACK*(t: typedesc[GameSkillType]): GameSkillType =
    if not GameSkillType_ATTACKSet:
        GameSkillType_ATTACKSet = true
        GameSkillType_ATTACKValue = newGameSkillType("Attack")
    GameSkillType_ATTACKValue
proc `ATTACK=`*(t: typedesc[GameSkillType], value: GameSkillType) =
    GameSkillType_ATTACKSet = true
    GameSkillType_ATTACKValue = value

var GameSkillType_TRANSPORTValue: GameSkillType
var GameSkillType_TRANSPORTSet = false
proc TRANSPORT*(t: typedesc[GameSkillType]): GameSkillType =
    if not GameSkillType_TRANSPORTSet:
        GameSkillType_TRANSPORTSet = true
        GameSkillType_TRANSPORTValue = newGameSkillType("Transport")
    GameSkillType_TRANSPORTValue
proc `TRANSPORT=`*(t: typedesc[GameSkillType], value: GameSkillType) =
    GameSkillType_TRANSPORTSet = true
    GameSkillType_TRANSPORTValue = value


# Java field initializers run after the base initializer
proc initFieldsGameSkillType(this: GameSkillType) =
    this.SPELL_GAME_SKILL_TYPE = "SpellGameSkillType: "
    this.name = ""
    discard

proc initGameSkillType*(this: GameSkillType, name: string) =
        this.initFieldsGameSkillType()
        this.setName(name)

proc newGameSkillType*(name: string): GameSkillType =
    result = GameSkillType()
    initGameSkillType(result, name)

method getName*(this: GameSkillType): string {.base, discardable.} =
        return this.name

method setName*(this: GameSkillType, name: string) {.base.} =
        this.name = name

method toString*(this: GameSkillType): string {.discardable.} =
        return jstr(this.SPELL_GAME_SKILL_TYPE) & jstr(this.getName())

when defined(jStaticCheck):
    proc jStaticCheckGameSkillType() {.used.} =
        discard GameSkillType.MANA
        discard GameSkillType.REPLENISH
        discard GameSkillType.TIMED
        discard GameSkillType.ATTACK
        discard GameSkillType.TRANSPORT


