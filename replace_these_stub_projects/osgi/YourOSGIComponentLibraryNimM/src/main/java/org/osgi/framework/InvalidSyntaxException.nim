# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InvalidSyntaxException* = ref object of JException

proc newInvalidSyntaxException*(): InvalidSyntaxException



proc initInvalidSyntaxException*(this: InvalidSyntaxException) =
    when declared(initException): initException(this)

proc newInvalidSyntaxException*(): InvalidSyntaxException =
    result = jnewNamed(InvalidSyntaxException(), "org.osgi.framework.InvalidSyntaxException")
    initInvalidSyntaxException(result)

when declared(newInvalidSyntaxExceptionHook0):
    newInvalidSyntaxExceptionHook0 = proc (): JException = newInvalidSyntaxException()

