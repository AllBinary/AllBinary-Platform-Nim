# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/android/ActivityFractureUtil as ActivityFractureUtilModule
export ActivityFractureUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/input/AndroidGameKey as AndroidGameKeyModule
export AndroidGameKeyModule
import org/allbinary/game/input/Input as InputModule
export InputModule

type
    AndroidKeyFactory* = ref object of ActivityFractureUtil
        logUtil*: LogUtil
        UNKNOWN*: AndroidGameKey
        KEYCODE_BUTTON_L1*: AndroidGameKey
        KEYCODE_BUTTON_R1*: AndroidGameKey
        KEYCODE_BUTTON_THUMBR*: AndroidGameKey
        KEYCODE_BUTTON_THUMBL*: AndroidGameKey
        KEYCODE_BUTTON_START*: AndroidGameKey
        KEYCODE_BUTTON_MODE*: AndroidGameKey
        KEYCODE_BUTTON_B*: AndroidGameKey
        KEYCODE_BUTTON_A*: AndroidGameKey
        KEYCODE_BUTTON_X*: AndroidGameKey
        KEYCODE_BUTTON_Y*: AndroidGameKey
        KEYCODE_BUTTON_L2*: AndroidGameKey
        KEYCODE_BUTTON_R2*: AndroidGameKey
        KEYCODE_BUTTON_SELECT*: AndroidGameKey
        KEYCODE_BUTTON_C*: AndroidGameKey
        KEYCODE_BUTTON_Z*: AndroidGameKey
        KEYCODE_BUTTON_1*: AndroidGameKey
        KEYCODE_BUTTON_10*: AndroidGameKey
        KEYCODE_BUTTON_11*: AndroidGameKey
        KEYCODE_BUTTON_12*: AndroidGameKey
        KEYCODE_BUTTON_13*: AndroidGameKey
        KEYCODE_BUTTON_14*: AndroidGameKey
        KEYCODE_BUTTON_15*: AndroidGameKey
        KEYCODE_BUTTON_16*: AndroidGameKey
        KEYCODE_BUTTON_2*: AndroidGameKey
        KEYCODE_BUTTON_3*: AndroidGameKey
        KEYCODE_BUTTON_4*: AndroidGameKey
        KEYCODE_BUTTON_5*: AndroidGameKey
        KEYCODE_BUTTON_6*: AndroidGameKey
        KEYCODE_BUTTON_7*: AndroidGameKey
        KEYCODE_BUTTON_8*: AndroidGameKey
        KEYCODE_BUTTON_9*: AndroidGameKey
        SOFT_LEFT*: AndroidGameKey
        SOFT_RIGHT*: AndroidGameKey
        HOME*: AndroidGameKey
        BACK*: AndroidGameKey
        CALL*: AndroidGameKey
        ENDCALL*: AndroidGameKey
        ZERO*: AndroidGameKey
        ONE*: AndroidGameKey
        TWO*: AndroidGameKey
        THREE*: AndroidGameKey
        FOUR*: AndroidGameKey
        FIVE*: AndroidGameKey
        SIX*: AndroidGameKey
        SEVEN*: AndroidGameKey
        EIGHT*: AndroidGameKey
        NINE*: AndroidGameKey
        STAR*: AndroidGameKey
        POUND*: AndroidGameKey
        DPAD_UP*: AndroidGameKey
        DPAD_DOWN*: AndroidGameKey
        DPAD_LEFT*: AndroidGameKey
        DPAD_RIGHT*: AndroidGameKey
        DPAD_CENTER*: AndroidGameKey
        VOLUME_UP*: AndroidGameKey
        VOLUME_DOWN*: AndroidGameKey
        POWER*: AndroidGameKey
        CAMERA*: AndroidGameKey
        CLEAR*: AndroidGameKey
        A*: AndroidGameKey
        B*: AndroidGameKey
        C*: AndroidGameKey
        D*: AndroidGameKey
        E*: AndroidGameKey
        F*: AndroidGameKey
        G*: AndroidGameKey
        H*: AndroidGameKey
        I*: AndroidGameKey
        J*: AndroidGameKey
        K*: AndroidGameKey
        L*: AndroidGameKey
        M*: AndroidGameKey
        N*: AndroidGameKey
        O*: AndroidGameKey
        P*: AndroidGameKey
        Q*: AndroidGameKey
        R*: AndroidGameKey
        S*: AndroidGameKey
        T*: AndroidGameKey
        U*: AndroidGameKey
        V*: AndroidGameKey
        W*: AndroidGameKey
        X*: AndroidGameKey
        Y*: AndroidGameKey
        Z*: AndroidGameKey
        jfieldCOMMA*: AndroidGameKey
        PERIOD*: AndroidGameKey
        ALT_LEFT*: AndroidGameKey
        ALT_RIGHT*: AndroidGameKey
        SHIFT_LEFT*: AndroidGameKey
        SHIFT_RIGHT*: AndroidGameKey
        TAB*: AndroidGameKey
        SPACE*: AndroidGameKey
        SYM*: AndroidGameKey
        EXPLORER*: AndroidGameKey
        ENVELOPE*: AndroidGameKey
        ENTER*: AndroidGameKey
        DEL*: AndroidGameKey
        GRAVE*: AndroidGameKey
        MINUS*: AndroidGameKey
        EQUALS*: AndroidGameKey
        LEFT_BRACKET*: AndroidGameKey
        RIGHT_BRACKET*: AndroidGameKey
        BACKSLASH*: AndroidGameKey
        SEMICOLON*: AndroidGameKey
        APOSTROPHE*: AndroidGameKey
        SLASH*: AndroidGameKey
        AT*: AndroidGameKey
        NUM*: AndroidGameKey
        HEADSETHOOK*: AndroidGameKey
        FOCUS*: AndroidGameKey
        PLUS*: AndroidGameKey
        MENU*: AndroidGameKey
        NOTIFICATION*: AndroidGameKey
        SEARCH*: AndroidGameKey

proc newAndroidKeyFactory*(): AndroidKeyFactory
method init*(this: AndroidKeyFactory) {.base.}
method isSubmission*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
method isDelete*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
method isBackSpace*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
method isLeft*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
method isRight*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
method isUp*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
method isDown*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
method isEnter*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.}
template COMMA*(this: AndroidKeyFactory): untyped = this.jfieldCOMMA
template `COMMA=`*(this: AndroidKeyFactory, value: untyped) = this.jfieldCOMMA = value

import android/view/KeyEvent as KeyEventModule
export KeyEventModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsAndroidKeyFactory(this: AndroidKeyFactory) =
    this.logUtil = LogUtil.getInstance()
    this.UNKNOWN = newAndroidGameKey(KeyEvent.KEYCODE_UNKNOWN, "UNKNOWN")
    this.KEYCODE_BUTTON_L1 = this.UNKNOWN
    this.KEYCODE_BUTTON_R1 = this.UNKNOWN
    this.KEYCODE_BUTTON_THUMBR = this.UNKNOWN
    this.KEYCODE_BUTTON_THUMBL = this.UNKNOWN
    this.KEYCODE_BUTTON_START = this.UNKNOWN
    this.KEYCODE_BUTTON_MODE = this.UNKNOWN
    this.KEYCODE_BUTTON_B = this.UNKNOWN
    this.KEYCODE_BUTTON_A = this.UNKNOWN
    this.KEYCODE_BUTTON_X = this.UNKNOWN
    this.KEYCODE_BUTTON_Y = this.UNKNOWN
    this.KEYCODE_BUTTON_L2 = this.UNKNOWN
    this.KEYCODE_BUTTON_R2 = this.UNKNOWN
    this.KEYCODE_BUTTON_SELECT = this.UNKNOWN
    this.KEYCODE_BUTTON_C = this.UNKNOWN
    this.KEYCODE_BUTTON_Z = this.UNKNOWN
    this.KEYCODE_BUTTON_1 = this.UNKNOWN
    this.KEYCODE_BUTTON_10 = this.UNKNOWN
    this.KEYCODE_BUTTON_11 = this.UNKNOWN
    this.KEYCODE_BUTTON_12 = this.UNKNOWN
    this.KEYCODE_BUTTON_13 = this.UNKNOWN
    this.KEYCODE_BUTTON_14 = this.UNKNOWN
    this.KEYCODE_BUTTON_15 = this.UNKNOWN
    this.KEYCODE_BUTTON_16 = this.UNKNOWN
    this.KEYCODE_BUTTON_2 = this.UNKNOWN
    this.KEYCODE_BUTTON_3 = this.UNKNOWN
    this.KEYCODE_BUTTON_4 = this.UNKNOWN
    this.KEYCODE_BUTTON_5 = this.UNKNOWN
    this.KEYCODE_BUTTON_6 = this.UNKNOWN
    this.KEYCODE_BUTTON_7 = this.UNKNOWN
    this.KEYCODE_BUTTON_8 = this.UNKNOWN
    this.KEYCODE_BUTTON_9 = this.UNKNOWN
    this.SOFT_LEFT = newAndroidGameKey(KeyEvent.KEYCODE_SOFT_LEFT, "SOFT_LEFT")
    this.SOFT_RIGHT = newAndroidGameKey(KeyEvent.KEYCODE_SOFT_RIGHT, "SOFT_RIGHT")
    this.HOME = newAndroidGameKey(KeyEvent.KEYCODE_HOME, "HOME")
    this.BACK = newAndroidGameKey(KeyEvent.KEYCODE_BACK, "BACK")
    this.CALL = newAndroidGameKey(KeyEvent.KEYCODE_CALL, "CALL")
    this.ENDCALL = newAndroidGameKey(KeyEvent.KEYCODE_ENDCALL, "ENDCALL")
    this.ZERO = newAndroidGameKey(KeyEvent.KEYCODE_0, CommonPhoneStrings.getInstance().ZERO)
    this.ONE = newAndroidGameKey(KeyEvent.KEYCODE_1, CommonPhoneStrings.getInstance().ONE)
    this.TWO = newAndroidGameKey(KeyEvent.KEYCODE_2, CommonPhoneStrings.getInstance().TWO)
    this.THREE = newAndroidGameKey(KeyEvent.KEYCODE_3, CommonPhoneStrings.getInstance().THREE)
    this.FOUR = newAndroidGameKey(KeyEvent.KEYCODE_4, CommonPhoneStrings.getInstance().FOUR)
    this.FIVE = newAndroidGameKey(KeyEvent.KEYCODE_5, CommonPhoneStrings.getInstance().FIVE)
    this.SIX = newAndroidGameKey(KeyEvent.KEYCODE_6, CommonPhoneStrings.getInstance().SIX)
    this.SEVEN = newAndroidGameKey(KeyEvent.KEYCODE_7, CommonPhoneStrings.getInstance().SEVEN)
    this.EIGHT = newAndroidGameKey(KeyEvent.KEYCODE_8, CommonPhoneStrings.getInstance().EIGHT)
    this.NINE = newAndroidGameKey(KeyEvent.KEYCODE_9, CommonPhoneStrings.getInstance().NINE)
    this.STAR = newAndroidGameKey(KeyEvent.KEYCODE_STAR, CommonPhoneStrings.getInstance().STAR)
    this.POUND = newAndroidGameKey(KeyEvent.KEYCODE_POUND, CommonPhoneStrings.getInstance().POUND)
    this.DPAD_UP = newAndroidGameKey(KeyEvent.KEYCODE_DPAD_UP, "UP")
    this.DPAD_DOWN = newAndroidGameKey(KeyEvent.KEYCODE_DPAD_DOWN, "DOWN")
    this.DPAD_LEFT = newAndroidGameKey(KeyEvent.KEYCODE_DPAD_LEFT, "LEFT")
    this.DPAD_RIGHT = newAndroidGameKey(KeyEvent.KEYCODE_DPAD_RIGHT, "RIGHT")
    this.DPAD_CENTER = newAndroidGameKey(KeyEvent.KEYCODE_DPAD_CENTER, "CENTER")
    this.VOLUME_UP = newAndroidGameKey(KeyEvent.KEYCODE_VOLUME_UP, "VOLUME_UP")
    this.VOLUME_DOWN = newAndroidGameKey(KeyEvent.KEYCODE_VOLUME_DOWN, "VOLUME_DOWN")
    this.POWER = newAndroidGameKey(KeyEvent.KEYCODE_POWER, "POWER")
    this.CAMERA = newAndroidGameKey(KeyEvent.KEYCODE_CAMERA, "CAMERA")
    this.CLEAR = newAndroidGameKey(KeyEvent.KEYCODE_CLEAR, "CLEAR")
    this.A = newAndroidGameKey(KeyEvent.KEYCODE_A, "A")
    this.B = newAndroidGameKey(KeyEvent.KEYCODE_B, "B")
    this.C = newAndroidGameKey(KeyEvent.KEYCODE_C, "C")
    this.D = newAndroidGameKey(KeyEvent.KEYCODE_D, "D")
    this.E = newAndroidGameKey(KeyEvent.KEYCODE_E, "E")
    this.F = newAndroidGameKey(KeyEvent.KEYCODE_F, "F")
    this.G = newAndroidGameKey(KeyEvent.KEYCODE_G, "G")
    this.H = newAndroidGameKey(KeyEvent.KEYCODE_H, "H")
    this.I = newAndroidGameKey(KeyEvent.KEYCODE_I, "I")
    this.J = newAndroidGameKey(KeyEvent.KEYCODE_J, "J")
    this.K = newAndroidGameKey(KeyEvent.KEYCODE_K, "K")
    this.L = newAndroidGameKey(KeyEvent.KEYCODE_L, "L")
    this.M = newAndroidGameKey(KeyEvent.KEYCODE_M, "M")
    this.N = newAndroidGameKey(KeyEvent.KEYCODE_N, "N")
    this.O = newAndroidGameKey(KeyEvent.KEYCODE_O, "O")
    this.P = newAndroidGameKey(KeyEvent.KEYCODE_P, "P")
    this.Q = newAndroidGameKey(KeyEvent.KEYCODE_Q, "Q")
    this.R = newAndroidGameKey(KeyEvent.KEYCODE_R, "R")
    this.S = newAndroidGameKey(KeyEvent.KEYCODE_S, "S")
    this.T = newAndroidGameKey(KeyEvent.KEYCODE_T, "T")
    this.U = newAndroidGameKey(KeyEvent.KEYCODE_U, "U")
    this.V = newAndroidGameKey(KeyEvent.KEYCODE_V, "V")
    this.W = newAndroidGameKey(KeyEvent.KEYCODE_W, "W")
    this.X = newAndroidGameKey(KeyEvent.KEYCODE_X, "X")
    this.Y = newAndroidGameKey(KeyEvent.KEYCODE_Y, "Y")
    this.Z = newAndroidGameKey(KeyEvent.KEYCODE_Z, "Z")
    this.COMMA = newAndroidGameKey(KeyEvent.KEYCODE_COMMA, "COMMA")
    this.PERIOD = newAndroidGameKey(KeyEvent.KEYCODE_PERIOD, AbPathData.getInstance().EXTENSION_SEP)
    this.ALT_LEFT = newAndroidGameKey(KeyEvent.KEYCODE_ALT_LEFT, "ALT_LEFT")
    this.ALT_RIGHT = newAndroidGameKey(KeyEvent.KEYCODE_ALT_RIGHT, "ALT_RIGHT")
    this.SHIFT_LEFT = newAndroidGameKey(KeyEvent.KEYCODE_SHIFT_LEFT, "SHIFT_LEFT")
    this.SHIFT_RIGHT = newAndroidGameKey(KeyEvent.KEYCODE_SHIFT_RIGHT, "SHIFT_RIGHT")
    this.TAB = newAndroidGameKey(KeyEvent.KEYCODE_TAB, "TAB")
    this.SPACE = newAndroidGameKey(KeyEvent.KEYCODE_SPACE, "SPACE")
    this.SYM = newAndroidGameKey(KeyEvent.KEYCODE_SYM, "SYM")
    this.EXPLORER = newAndroidGameKey(KeyEvent.KEYCODE_EXPLORER, "EXPLORER")
    this.ENVELOPE = newAndroidGameKey(KeyEvent.KEYCODE_ENVELOPE, "ENVELOPE")
    this.ENTER = newAndroidGameKey(KeyEvent.KEYCODE_ENTER, "ENTER")
    this.DEL = newAndroidGameKey(KeyEvent.KEYCODE_DEL, "DEL")
    this.GRAVE = newAndroidGameKey(KeyEvent.KEYCODE_GRAVE, "GRAVE")
    this.MINUS = newAndroidGameKey(KeyEvent.KEYCODE_MINUS, "MINUS")
    this.EQUALS = newAndroidGameKey(KeyEvent.KEYCODE_EQUALS, "EQUALS")
    this.LEFT_BRACKET = newAndroidGameKey(KeyEvent.KEYCODE_LEFT_BRACKET, "LEFT_BRACKET")
    this.RIGHT_BRACKET = newAndroidGameKey(KeyEvent.KEYCODE_RIGHT_BRACKET, "RIGHT_BRACKET")
    this.BACKSLASH = newAndroidGameKey(KeyEvent.KEYCODE_BACKSLASH, "BACKSLASH")
    this.SEMICOLON = newAndroidGameKey(KeyEvent.KEYCODE_SEMICOLON, "SEMICOLON")
    this.APOSTROPHE = newAndroidGameKey(KeyEvent.KEYCODE_APOSTROPHE, "APOSTROPHE")
    this.SLASH = newAndroidGameKey(KeyEvent.KEYCODE_SLASH, "SLASH")
    this.AT = newAndroidGameKey(KeyEvent.KEYCODE_AT, "AT")
    this.NUM = newAndroidGameKey(KeyEvent.KEYCODE_NUM, "NUM")
    this.HEADSETHOOK = newAndroidGameKey(KeyEvent.KEYCODE_HEADSETHOOK, "HEADSETHOOK")
    this.FOCUS = newAndroidGameKey(KeyEvent.KEYCODE_FOCUS, "FOCUS")
    this.PLUS = newAndroidGameKey(KeyEvent.KEYCODE_PLUS, "PLUS")
    this.MENU = newAndroidGameKey(KeyEvent.KEYCODE_MENU, "MENU")
    this.NOTIFICATION = newAndroidGameKey(KeyEvent.KEYCODE_NOTIFICATION, "NOTIFICATION")
    this.SEARCH = newAndroidGameKey(KeyEvent.KEYCODE_SEARCH, "SEARCH")
    discard

proc initAndroidKeyFactory*(this: AndroidKeyFactory) =
    initActivityFractureUtil(this)
    this.initFieldsAndroidKeyFactory()

proc newAndroidKeyFactory*(): AndroidKeyFactory =
    result = jnewNamed(AndroidKeyFactory(), "org.allbinary.game.input.AndroidKeyFactory")
    initAndroidKeyFactory(result)

method init*(this: AndroidKeyFactory) {.base.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF("Start/End", this, commonStrings.INIT)

method isSubmission*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        if (jSame(input, this.ENTER)):
            return true
        elif (jSame(input, this.DPAD_CENTER)):
            return true
        return false

method isDelete*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        return false

method isBackSpace*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        if (jSame(input, this.DEL)):
            return true
        return false

method isLeft*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        if (jSame(input, this.DPAD_LEFT)):
            return true
        return false

method isRight*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        if (jSame(input, this.DPAD_RIGHT)):
            return true
        return false

method isUp*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        if (jSame(input, this.DPAD_UP)):
            return true
        return false

method isDown*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        if (jSame(input, this.DPAD_DOWN)):
            return true
        return false

method isEnter*(this: AndroidKeyFactory, input: Input): bool {.base, discardable.} =
        if (jSame(input, this.DPAD_CENTER)):
            return true
        elif (jSame(input, this.ENTER)):
            return true
        elif (jSame(input, this.CALL)):
            return true
        return false

when declared(newAndroidKeyFactoryHook0):
    newAndroidKeyFactoryHook0 = proc (): ActivityFractureUtil = newAndroidKeyFactory()

