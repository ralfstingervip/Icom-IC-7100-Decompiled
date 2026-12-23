; ============================================================================
; Function: sub_28272
; Address:  0x00028272 - 0x0002828E (size=28 bytes, chunks=1)
; Callers (3):
;   <- 0x0002484C (sub_24804) [Code_Near_Call]
;   <- 0x000255BF (sub_255A7) [Code_Near_Call]
;   <- 0x00025603 (sub_255EB) [Code_Near_Call]
; Callees (1):
;   -> 0x0002826C (sub_2824A) [Code_Near_Jump]
; ============================================================================

sub_28272:
  ; XREF IN: 0x0002484C(Code_Near_Call), 0x000255BF(Code_Near_Call), 0x00025603(Code_Near_Call)
  00028272  3C2A              mov     #2, AR2
  00028274  A003              mov     *AR0+, AC0
  00028276  1344A0            || cmp T0 < AR2, TC1
  00028279  0464F0            bcc     loc_2826C, TC1  ; XREF OUT: 0x0002826C:loc_2826C
  0002827C  7C0002C4          sub     #2, T0, AR4
  00028280  52CC              mov     AR4, CSR
  00028282  A103              mov     *AR0+, AC1
  00028284  4800              rpt     CSR
  00028286  A103              mov     *AR0+, AC1
  00028288  2F10              || max AC1, AC0
  0002828A  2204              mov     AC0, T0
  0002828C  4804              ret
