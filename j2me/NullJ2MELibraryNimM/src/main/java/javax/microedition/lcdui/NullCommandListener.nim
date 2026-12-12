# Generated Code Do Not Modify
# package javax.microedition.lcdui

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/CommandListener as CommandListenerModule
export CommandListenerModule
import javax/microedition/lcdui/Command as CommandModule
export CommandModule
import javax/microedition/lcdui/Displayable as DisplayableModule
export DisplayableModule

type
    NullCommandListener* = ref object of CommandListener

proc newNullCommandListener*(): NullCommandListener
method commandAction*(this: NullCommandListener, c: Command, d: Displayable)


var NullCommandListener_NULL_COMMAND_LISTENERStaticValue: NullCommandListener
var NullCommandListener_NULL_COMMAND_LISTENERStaticSet = false
var NullCommandListener_NULL_COMMAND_LISTENERStaticFailed = false
proc NULL_COMMAND_LISTENERStatic*(t: typedesc[NullCommandListener]): NullCommandListener =
    if not NullCommandListener_NULL_COMMAND_LISTENERStaticSet:
        NullCommandListener_NULL_COMMAND_LISTENERStaticSet = true
        try:
            NullCommandListener_NULL_COMMAND_LISTENERStaticValue = newNullCommandListener()
        except JException:
            NullCommandListener_NULL_COMMAND_LISTENERStaticFailed = true
            raise
    elif NullCommandListener_NULL_COMMAND_LISTENERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullCommandListener")
    NullCommandListener_NULL_COMMAND_LISTENERStaticValue


proc initNullCommandListener*(this: NullCommandListener) =
    discard

proc newNullCommandListener*(): NullCommandListener =
    result = jnewNamed(NullCommandListener(), "javax.microedition.lcdui.NullCommandListener")
    initNullCommandListener(result)

method commandAction*(this: NullCommandListener, c: Command, d: Displayable) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullCommandListener() {.used.} =
        discard NullCommandListener.NULL_COMMAND_LISTENERStatic


when defined(jClinits):
    proc jclinitNullCommandListener*() =
        discard NullCommandListener.NULL_COMMAND_LISTENERStatic


