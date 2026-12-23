; ============================================================================
; Function: sub_1393B
; Address:  0x0001393B - 0x00013967 (size=44 bytes, chunks=1)
; Callers (4):
;   <- 0x0001626D (sub_1623F) [Code_Near_Call]
;   <- 0x000162CB (sub_1623F) [Code_Near_Call]
;   <- 0x00016313 (sub_1623F) [Code_Near_Call]
;   <- 0x00016347 (sub_1623F) [Code_Near_Call]
; ============================================================================

sub_1393B:
  ; XREF IN: 0x0001626D(Code_Near_Call), 0x000162CB(Code_Near_Call), 0x00016313(Code_Near_Call), 0x00016347(Code_Near_Call)
  0001393B  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013941  A961              mov     *AR3, AR1
  00013943  1901A4            || and #1, T0, AR2
  00013946  EC0092            bclr    @0, AR1
  00013949  2A9A              or      AR1, AR2
  0001394B  CA61              mov     AR2, *AR3
  0001394D  A96D066E          mov     *AR3(#66Eh), AR1
  00013951  EC0290            bset    @1, AR1
  00013954  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013959  A96D066F          mov     *AR3(#66Fh), AR1
  0001395D  EC0290            bset    @1, AR1
  00013960  C931004571        mov     AR1, *(#word_8AE2)  ; XREF OUT: 0x00008AE2:word_8AE2
  00013965  4804              ret
