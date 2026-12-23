; ============================================================================
; Function: sub_FFF0D3E6
; Address:  0xFFF0D3E6 - 0xFFF0D444 (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F956 (sub_FFF0D498) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF0D444 (sub_FFF0D444) [Code_Near_Call]
;   -> 0xFFF0D47F (sub_FFF0D47F) [Code_Near_Call]
; ============================================================================

sub_FFF0D3E6:
  ; XREF IN: 0xFFF3F956(Code_Near_Call)
  FFF0D3E6  6E67              pushm   r6-r7
  FFF0D3E8  6040              sub     #4, sp
  FFF0D3EA  6607              mov.l   #0, r7
  FFF0D3EC  5B14              movu.b  r1, r4
  FFF0D3EE  7614A000          mul     #0A0h, r4
  FFF0D3F2  7375CADE01        add     #1DECAh, r7, r5
  FFF0D3F7  FF2154            add     r5, r4, r1
  FFF0D3FA  EF02              mov.l   sp, r2
  FFF0D3FC  4371              sub     r7, r1
  FFF0D3FE  6613              mov.l   #1, r3
  FFF0D400  05AEA100          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D404  F407              btst    #7, [sp].b
  FFF0D406  FCDB52            scgeu.l r5
  FFF0D409  715600            add     #0, r5, r6
  FFF0D40C  2133              bne.b   loc_FFF0D43F  ; XREF OUT: 0xFFF0D43F:loc_FFF0D43F
  FFF0D40E  393600            bsr.w   sub_FFF0D444  ; XREF OUT: 0xFFF0D444:sub_FFF0D444
  FFF0D411  6101              cmp     #0, r1
  FFF0D413  200D              beq.b   loc_FFF0D420  ; XREF OUT: 0xFFF0D420:loc_FFF0D420
  FFF0D415  6605              mov.l   #0, r5
  FFF0D417  7351D4C501        add     #1C5D4h, r5, r1
  FFF0D41C  EF02              mov.l   sp, r2
  FFF0D41E  2E12              bra.b   loc_FFF0D430  ; XREF OUT: 0xFFF0D430:loc_FFF0D430
loc_FFF0D420:
  ; XREF IN: 0xFFF0D413(Code_Near_Jump)
  FFF0D420  395F00            bsr.w   sub_FFF0D47F  ; XREF OUT: 0xFFF0D47F:sub_FFF0D47F
  FFF0D423  6101              cmp     #0, r1
  FFF0D425  201A              beq.b   loc_FFF0D43F  ; XREF OUT: 0xFFF0D43F:loc_FFF0D43F
  FFF0D427  6605              mov.l   #0, r5
  FFF0D429  735121C601        add     #1C621h, r5, r1
  FFF0D42E  EF02              mov.l   sp, r2
loc_FFF0D430:
  ; XREF IN: 0xFFF0D41E(Code_Near_Jump)
  FFF0D430  4371              sub     r7, r1
  FFF0D432  6613              mov.l   #1, r3
  FFF0D434  057AA100          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D438  F407              btst    #7, [sp].b
  FFF0D43A  FCDB52            scgeu.l r5
  FFF0D43D  EF56              mov.l   r5, r6
loc_FFF0D43F:
  ; XREF IN: 0xFFF0D40C(Code_Near_Jump), 0xFFF0D425(Code_Near_Jump)
  FFF0D43F  5B61              movu.b  r6, r1
  FFF0D441  3F6703            rtsd    #0Ch, r6-r7
