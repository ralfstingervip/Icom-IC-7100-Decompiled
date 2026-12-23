; ============================================================================
; Function: sub_13906
; Address:  0x00013906 - 0x00013927 (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0x00013E2F (sub_13DE1) [Code_Near_Call]
;   <- 0x0001450D (sub_144ED) [Code_Near_Call]
; ============================================================================

sub_13906:
  ; XREF IN: 0x00013E2F(Code_Near_Call), 0x0001450D(Code_Near_Call)
  00013906  2240              mov     T0, AC0
  00013908  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  0001390E  76FF0090          bfxtr   #0FF00h, AC0, AR1
  00013912  C977              mov     AR1, *AR3(T1)
  00013914  18FF00            and     #0FFh, AC0, AC0
  00013917  C079              mov     AC0, +AR3
  00013919  A96D066E          mov     *AR3(#66Eh), AR1
  0001391D  EC0A90            bset    @5, AR1
  00013920  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013925  4804              ret
