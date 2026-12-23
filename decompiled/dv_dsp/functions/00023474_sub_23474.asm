; ============================================================================
; Function: sub_23474
; Address:  0x00023474 - 0x000234A7 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0x000237B2 (sub_23560) [Code_Near_Call]
; ============================================================================

sub_23474:
  ; XREF IN: 0x000237B2(Code_Near_Call)
  00023474  ED8D0800A8        mov     dbl(*AR4(#0A8h)), AC0
  00023479  B261              mov     *AR3 << #16, AC2
  0002347B  ED2114            sub     AC0, dbl(*AR1), AC1
  0002347E  10A53F            sfts    AC2, #-1
  00023481  10053F            sfts    AC0, #-1
  00023484  EB8D0800A8        mov     AC0, dbl(*AR4(#0A8h))
  00023489  BE61              mov     hi(AC2), *AR3
  0002348B  11553F            || sfts AC1, #-1
  0002348E  ED8D0800A8        mov     dbl(*AR4(#0A8h)), AC0
  00023493  ED8D5000A8        add     dbl(*AR4(#0A8h)), AC1
  00023498  8B40              mov     *AR2 << #16, AC2
  0002349A  02EB08            || mov AC0, dbl(*AR0)
  0002349D  EB2118            mov     AC1, dbl(*AR1)
  000234A0  11A53F            || sfts AC2, #-1
  000234A3  BE41              mov     hi(AC2), *AR2
  000234A5  4804              ret
