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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/module/game/skill/GameSkillType as GameSkillTypeModule
export GameSkillTypeModule
import org/allbinary/input/automation/module/game/skill/GameSkillPropertyInterface as GameSkillPropertyInterfaceModule
export GameSkillPropertyInterfaceModule

type
    GameSkill* = ref object of JObject
        gameSkillType*: GameSkillType
        extra*: string
        time*: int32
        vector*: BasicArrayList
        GAME_SKILL_LABEL*: string
        EXTRA_LABEL*: string
        TIME_LABEL*: string

proc newGameSkill*(gameSkillType: GameSkillType, extra: string, time: int32): GameSkill
proc initGameSkill*(this: GameSkill, gameSkillType: GameSkillType, extra: string, time: int32)
method getGameSkillType*(this: GameSkill): GameSkillType {.base, discardable.}
method setGameSkillType*(this: GameSkill, gameSkillType: GameSkillType) {.base.}
method getExtra*(this: GameSkill): string {.base, discardable.}
method setExtra*(this: GameSkill, extra: string) {.base.}
method getTime*(this: GameSkill): int32 {.base, discardable.}
method setTime*(this: GameSkill, time: int32) {.base.}
method addProperty*(this: GameSkill, gameSkillPropertyInterface: GameSkillPropertyInterface) {.base.}
method getProperties*(this: GameSkill): BasicArrayList {.base, discardable.}
proc getInstance*(t: typedesc[GameSkill], gameSkillType: GameSkillType, extra: string): GameSkill {.discardable.}
method toString*(this: GameSkill): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule

var GameSkill_hashMapValue: HashMap
var GameSkill_hashMapSet = false
var GameSkill_hashMapFailed = false
proc hashMap*(t: typedesc[GameSkill]): HashMap =
    if not GameSkill_hashMapSet:
        GameSkill_hashMapSet = true
        try:
            GameSkill_hashMapValue = StdUtil.getInstance().createHashMap()
        except JException:
            GameSkill_hashMapFailed = true
            raise
    elif GameSkill_hashMapFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameSkill")
    GameSkill_hashMapValue
proc `hashMap=`*(t: typedesc[GameSkill], value: HashMap) =
    GameSkill_hashMapSet = true
    GameSkill_hashMapValue = value


# Java field initializers run after the base initializer
proc initFieldsGameSkill(this: GameSkill) =
    
    this.extra = ""
    this.time = 0
    
    this.GAME_SKILL_LABEL = "GameSkill: "
    this.EXTRA_LABEL = "Extra: "
    this.TIME_LABEL = "Time: "
    discard

proc initGameSkill*(this: GameSkill, gameSkillType: GameSkillType, extra: string, time: int32) =
        this.initFieldsGameSkill()
        this.setGameSkillType(gameSkillType)
        this.setExtra(extra)
        this.setTime(time)
        this.vector = newBasicArrayListD()
        GameSkill.hashMap.put(newStringMaker().append(this.getGameSkillType().getName()).append(CommonSeps.getInstance().SPACE).append(extra).toString(), this)

proc newGameSkill*(gameSkillType: GameSkillType, extra: string, time: int32): GameSkill =
    result = jnewNamed(GameSkill(), "org.allbinary.input.automation.module.game.skill.GameSkill")
    initGameSkill(result, gameSkillType, extra, time)

method getGameSkillType*(this: GameSkill): GameSkillType {.base, discardable.} =
        return this.gameSkillType

method setGameSkillType*(this: GameSkill, gameSkillType: GameSkillType) {.base.} =
        this.gameSkillType = gameSkillType

method getExtra*(this: GameSkill): string {.base, discardable.} =
        return this.extra

method setExtra*(this: GameSkill, extra: string) {.base.} =
        this.extra = extra

method getTime*(this: GameSkill): int32 {.base, discardable.} =
        return this.time

method setTime*(this: GameSkill, time: int32) {.base.} =
        this.time = time

method addProperty*(this: GameSkill, gameSkillPropertyInterface: GameSkillPropertyInterface) {.base.} =
        this.vector.add(gameSkillPropertyInterface)

method getProperties*(this: GameSkill): BasicArrayList {.base, discardable.} =
        return this.vector

proc getInstance*(t: typedesc[GameSkill], gameSkillType: GameSkillType, extra: string): GameSkill {.discardable.} =
        return GameSkill(JObject(GameSkill.hashMap.get(newStringMaker().append(gameSkillType.getName()).append(CommonSeps.getInstance().SPACE).append(extra).toString())))

method toString*(this: GameSkill): string {.discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.GAME_SKILL_LABEL)
        stringBuffer.append(this.getGameSkillType().toString())
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(this.EXTRA_LABEL)
        stringBuffer.append(this.getExtra())
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(this.TIME_LABEL)
        stringBuffer.appendlong(int64(this.getTime()))
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckGameSkill() {.used.} =
        discard GameSkill.getInstance(default(GameSkillType), default(string))
        discard GameSkill.hashMap


when defined(jClinits):
    proc jclinitGameSkill*() =
        discard GameSkill.hashMap


