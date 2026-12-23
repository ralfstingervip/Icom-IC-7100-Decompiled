; ============================================================================
; Function: sub_218BF
; Address:  0x000218BF - 0x00021918 (size=89 bytes, chunks=1)
; Callers (2):
;   <- 0x00021A9F (sub_21A7C) [Code_Near_Call]
;   <- 0x00021AFB (sub_21A7C) [Code_Near_Call]
; Callees (1):
;   -> 0x000244FA (sub_244FA) [Code_Near_Call]
; ============================================================================

sub_218BF:
  ; XREF IN: 0x00021A9F(Code_Near_Call), 0x00021AFB(Code_Near_Call)
  000218BF  5066              psh     T2
  000218C1  4EFE              aadd    #-2, SP
  000218C3  2246              mov     T0, T2
  000218C5  5240              mov     T0, hi(AC0)
  000218C7  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000218CA  6786              bcc     loc_218DB, T2 == #0  ; XREF OUT: 0x000218DB:loc_218DB
  000218CC  226A              mov     T2, AR2
  000218CE  265A              sub     T1, AR2
  000218D0  3F19              || mov #-1, AR1
  000218D2  12AC90            cmp     AR2 != AR1, TC1
  000218D5  4216              sub     #1, T2
  000218D7  9EF4              xccpart !TC1
  000218D9  4A02              b       loc_218DD  ; XREF OUT: 0x000218DD:loc_218DD
loc_218DB:
  ; XREF IN: 0x000218CA(Code_Near_Jump)
  000218DB  4016              add     #1, T2
loc_218DD:
  ; XREF IN: 0x000218D9(Code_Near_Jump)
  000218DD  146080            aadd    T2, AR0
  000218E0  B405              amar    *AR0-
  000218E2  B315              mov     *(AR0-T1) << #16, AC3
  000218E4  B101              mov     *AR0 << #16, AC1
  000218E6  11353F            || sfts AC3, #-1, AC0
  000218E9  10953F            sfts    AC1, #-1, AC2
  000218EC  B213              mov     *(AR0+T1) << #16, AC2
  000218EE  2520              || add AC2, AC0
  000218F0  2620              sub     AC2, AC0
  000218F2  4404              mov     hi(AC0), T0
  000218F4  045418            bcc     loc_2190F, T0 >= #0  ; XREF OUT: 0x0002190F:loc_2190F
  000218F7  10B53E            sfts    AC3, #-2, AC2
  000218FA  10153E            sfts    AC1, #-2, AC0
  000218FD  2620              sub     AC2, AC0
  000218FF  6C0244FA          call    sub_244FA  ; XREF OUT: 0x000244FA:sub_244FA
  00021903  5261              mov     T2, hi(AC1)
  00021905  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00021908  4450              sfts    AC0, #1
  0002190A  2410              add     AC1, AC0
  0002190C  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
loc_2190F:
  ; XREF IN: 0x000218F4(Code_Near_Jump)
  0002190F  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00021912  4E02              aadd    #2, SP
  00021914  5062              pop     T2
  00021916  4804              ret
