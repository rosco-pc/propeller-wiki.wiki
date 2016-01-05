## Various Examples


##### Simple "BLINK" code on `P0` -- assumes a `5 MHz` crystal and `80 MHz` operation

    CON
        _CLKMODE = xtal2 + pll16x
        _XINFREQ = 5_000_000

    PUB Start
        waitcnt(cnt + 2_000_000)	' small delay for PLL to warm up.

        dira[0] := 1

        repeat                          ' could be optimized more but we're going for simplicity
            outa[0] := 1
            waitcnt(cnt + 40_000_000)
            outa[0] := 0
            waitcnt(cnt + 40_000_000)

