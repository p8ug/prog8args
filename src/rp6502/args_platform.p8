%import rp6502_process

args {
    %option ignore_unused

    const ubyte MAXARGS = $20

    uword[] @nosplit argv = [$0000] * MAXARGS
    ubyte argc = 0

    ; Ask rp6502 os for args
    sub parse() -> bool {
        ubyte i

        ; get count from monitor
        argc = rp6502_process.args() - 1
        if argc > MAXARGS
            argc = MAXARGS

        ; copy pointers to our argv array
        i = 1
        repeat argc {
            argv[i-1] = rp6502_process.arg(i)
            i++
        }
        return argc > 0
    }
}
