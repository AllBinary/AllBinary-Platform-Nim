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
# package org.allbinary.game.score

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/game/GameInfo as GameInfoModule
export GameInfoModule
import org/allbinary/game/score/HighScoresResultsListener as HighScoresResultsListenerModule
export HighScoresResultsListenerModule
import org/allbinary/game/score/BasicHighScoresFactory as BasicHighScoresFactoryModule
export BasicHighScoresFactoryModule

type
    BasicHighScoresFactory_Anon_fetchHighScoresPreload_1* = ref object of ARunnable
        gameInfo*: GameInfo
        preload*: bool
        highScoresResultsListener*: HighScoresResultsListener
        jouter*: BasicHighScoresFactory

proc newBasicHighScoresFactory_Anon_fetchHighScoresPreload_1*(gameInfo: GameInfo, preload: bool, highScoresResultsListener: HighScoresResultsListener, jouter: BasicHighScoresFactory): BasicHighScoresFactory_Anon_fetchHighScoresPreload_1
proc initBasicHighScoresFactory_Anon_fetchHighScoresPreload_1*(this: BasicHighScoresFactory_Anon_fetchHighScoresPreload_1, gameInfo: GameInfo, preload: bool, highScoresResultsListener: HighScoresResultsListener, jouter: BasicHighScoresFactory)
method run*(this: BasicHighScoresFactory_Anon_fetchHighScoresPreload_1)

import org/allbinary/game/BasicHighScoresGameInfoFactory as BasicHighScoresGameInfoFactoryModule
export BasicHighScoresGameInfoFactoryModule
import org/allbinary/game/GameType as GameTypeModule
export GameTypeModule
import org/allbinary/game/GameTypeFactory as GameTypeFactoryModule
export GameTypeFactoryModule
import org/allbinary/game/score/remote/RemoteHighScores as RemoteHighScoresModule
export RemoteHighScoresModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/game/score/BasicHighScoresFactory as BasicHighScoresFactoryOuterModule
import org/allbinary/game/score/RecordStoreHighScores as RecordStoreHighScoresModule
export RecordStoreHighScoresModule
import org/allbinary/game/score/ScoreComparator as ScoreComparatorModule
export ScoreComparatorModule
import org/allbinary/game/score/LastFetchHighScoresFactory as LastFetchHighScoresFactoryModule
export LastFetchHighScoresFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBasicHighScoresFactory_Anon_fetchHighScoresPreload_1(this: BasicHighScoresFactory_Anon_fetchHighScoresPreload_1) =
    
    
    
    
    discard

proc initBasicHighScoresFactory_Anon_fetchHighScoresPreload_1*(this: BasicHighScoresFactory_Anon_fetchHighScoresPreload_1, gameInfo: GameInfo, preload: bool, highScoresResultsListener: HighScoresResultsListener, jouter: BasicHighScoresFactory) =
        initARunnable(this)
        this.initFieldsBasicHighScoresFactory_Anon_fetchHighScoresPreload_1()
        this.gameInfo = gameInfo
        this.preload = preload
        this.highScoresResultsListener = highScoresResultsListener
        this.jouter = jouter

proc newBasicHighScoresFactory_Anon_fetchHighScoresPreload_1*(gameInfo: GameInfo, preload: bool, highScoresResultsListener: HighScoresResultsListener, jouter: BasicHighScoresFactory): BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 =
    result = jnewNamed(BasicHighScoresFactory_Anon_fetchHighScoresPreload_1(), "org.allbinary.game.score.BasicHighScoresFactory_Anon_fetchHighScoresPreload_1")
    initBasicHighScoresFactory_Anon_fetchHighScoresPreload_1(result, gameInfo, preload, highScoresResultsListener, jouter)

method run*(this: BasicHighScoresFactory_Anon_fetchHighScoresPreload_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            logUtil.putF(this.jouter.commonStrings.START, this, this.jouter.FETCH)
            this.jouter.highScoresArray[0] = RecordStoreHighScores.getInstance(this.jouter.abeClientInformation, this.gameInfo, this.jouter.TOP, this.jouter.PERSONAL_HIGH_SCORES, this.jouter.SCORES, newScoreComparator(true))
            let gameType: GameType = this.gameInfo.getGameType()
            let gameTypeFactory: GameTypeFactory = GameTypeFactory.getInstance()
            var gameInfo2: GameInfo = this.gameInfo
            if (jSame(gameType, gameTypeFactory.SINGLE_PLAYER)) or (jSame(gameType, gameTypeFactory.BOT)):
                gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().SINGLE_PLAYER_SERVER
                discard
            elif (jSame(gameType, gameTypeFactory.MULTI_PLAYER)):
                gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().MULTI_PLAYER_SERVER
            this.jouter.highScoresArray[1] = RemoteHighScores.getInstancePreload(this.jouter.abeClientInformation, this.jouter.softwareInformation, gameInfo2, this.jouter.WORLD_TOP_SCORES, this.jouter.SCORES, BooleanFactory.getInstance().FALSE, this.preload)
            logUtil.putF(this.jouter.commonStrings.END, this, this.jouter.FETCH)
            LastFetchHighScoresFactory.getInstance().highScoresArray = this.jouter.highScoresArray
            this.highScoresResultsListener.setHighScoresArray(this.jouter.highScoresArray)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.FETCH, e)

when declared(newBasicHighScoresFactory_Anon_fetchHighScoresPreload_1Hook4):
    newBasicHighScoresFactory_Anon_fetchHighScoresPreload_1Hook4 = proc (gameInfo: GameInfo, preload: bool, highScoresResultsListener: HighScoresResultsListener, jouter: BasicHighScoresFactory): ARunnable = newBasicHighScoresFactory_Anon_fetchHighScoresPreload_1(gameInfo, preload, highScoresResultsListener, jouter)

