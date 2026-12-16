%import rp6502_process

args {
    %option ignore_unused

    const ubyte MAXARGS = $08

    uword[] @nosplit argv = [$0000] * MAXARGS
    ubyte argc = 0

    ; Ask rp6502 os for args
    sub parse() -> bool {
        ubyte i

        ; get count from monitor
        argc = rp6502_process.args()

        ; copy pointers to our argv array
        repeat argc {
            argv[i] = rp6502_process.arg(i)
            i++
        }
        return argc > 0
    }
}
