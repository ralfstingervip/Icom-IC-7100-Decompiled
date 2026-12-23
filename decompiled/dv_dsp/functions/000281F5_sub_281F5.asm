; ============================================================================
; Function: sub_281F5
; Address:  0x000281F5 - 0x0002821D (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0x00028237 (sub_2821D) [Code_Near_Call]
;   <- 0x0002B2A4 (sub_2B276) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_281F5:
  ; XREF IN: 0x00028237(Code_Near_Call), 0x0002B2A4(Code_Near_Call)
  000281F5  4EFF              aadd    #-1, SP
  000281F7  04051B            bcc     loc_28215, T1 == #0  ; XREF OUT: 0x00028215:loc_28215
  000281FA  3C2A              mov     #2, AR2
  000281FC  B023              mov     *AR1+ << #16, AC0
  000281FE  1344A0            || cmp T0 < AR2, TC1
  00028201  66E4              bcc     loc_28210, TC1  ; XREF OUT: 0x00028210:loc_28210
  00028203  7C0002A4          sub     #2, T0, AR2
  00028207  52AC              mov     AR2, CSR
  00028209  4800              rpt     CSR
  0002820B  8B24              mov     *AR1+ << #16, AC0
  0002820D  10E718            || mov hi(AC0 << T1), *AR0+
loc_28210:
  ; XREF IN: 0x00028201(Code_Near_Jump)
  00028210  E70318            mov     hi(AC0 << T1), *AR0+
  00028213  4A04              b       loc_28219  ; XREF OUT: 0x00028219:loc_28219
loc_28215:
  ; XREF IN: 0x000281F7(Code_Near_Jump)
  00028215  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
loc_28219:
  ; XREF IN: 0x00028213(Code_Near_Jump)
  00028219  4E01              aadd    #1, SP
  0002821B  4804              ret
