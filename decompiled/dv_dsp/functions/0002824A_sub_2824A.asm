; ============================================================================
; Function: sub_2824A
; Address:  0x0002824A - 0x00028272 (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0x00021A94 (sub_21A7C) [Code_Near_Call]
;   <- 0x00021AEE (sub_21A7C) [Code_Near_Call]
;   <- 0x00028279 (sub_28272) [Code_Near_Jump]
; ============================================================================

sub_2824A:
  ; XREF IN: 0x00021A94(Code_Near_Call), 0x00021AEE(Code_Near_Call)
  0002824A  3C2A              mov     #2, AR2
  0002824C  A003              mov     *AR0+, AC0
  0002824E  1344A0            || cmp T0 < AR2, TC1
  00028251  3C0B              mov     #0, AR3
  00028253  046416            bcc     loc_2826C, TC1  ; XREF OUT: 0x0002826C:loc_2826C
  00028256  7C0002C4          sub     #2, T0, AR4
  0002825A  52CE              mov     AR4, BRC0
  0002825C  A103              mov     *AR0+, AC1
  0002825E  3D1A              || mov #1, AR2
  00028260  4A86              rptblocal loc_28268  ; XREF OUT: 0x00028268:loc_28268
  00028262  2E10              max     AC1, AC0
  00028264  22AB              mov     AR2, AR3
  00028266  9EF6              xccpart !CARRY
loc_28268:
  ; XREF IN: 0x00028260(Data_Informational)
  00028268  A103              mov     *AR0+, AC1
  0002826A  411A              || add #1, AR2
loc_2826C:
  ; XREF IN: 0x00028253(Code_Near_Jump), 0x00028279(Code_Near_Jump)
  0002826C  22B4              mov     AR3, T0
  0002826E  2209              mov     AC0, AR1
  00028270  4804              ret
