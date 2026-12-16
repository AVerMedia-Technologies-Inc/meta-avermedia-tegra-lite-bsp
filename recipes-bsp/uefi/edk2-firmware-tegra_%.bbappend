FILESEXTRAPATHS:prepend:avermedia := "${THISDIR}/${PN}:"

# The patches keep the CRLF line endings of the edk2 sources.
SRC_URI:append:avermedia = " \
    file://0001-TerminalDxe-do-not-assert-on-a-stray-CSI-byte.patch \
    file://0002-XhciControllerDxe-quiesce-root-ports-and-remove-SS-core-voltage-on-teardown.patch;patchdir=../edk2-nvidia \
"
