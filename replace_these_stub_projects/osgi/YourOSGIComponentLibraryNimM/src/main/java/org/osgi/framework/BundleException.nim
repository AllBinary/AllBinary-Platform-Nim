# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BundleException* = ref object of JException

proc newBundleException*(): BundleException



proc initBundleException*(this: BundleException) =
    when declared(initException): initException(this)

proc newBundleException*(): BundleException =
    result = jnewNamed(BundleException(), "org.osgi.framework.BundleException")
    initBundleException(result)

when declared(newBundleExceptionHook0):
    newBundleExceptionHook0 = proc (): JException = newBundleException()

