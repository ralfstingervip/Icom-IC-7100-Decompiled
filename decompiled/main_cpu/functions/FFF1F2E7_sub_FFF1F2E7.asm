; ============================================================================
; Function: sub_FFF1F2E7
; Address:  0xFFF1F2E7 - 0xFFF1F315 (size=46 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF1F289 (sub_FFF1F289) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
; ============================================================================

sub_FFF1F2E7:
  ; XREF IN: 0xFFF1F2C2(Data_Offset)
  FFF1F2E7  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F2ED  FB42D6C00000      mov.l   #byte_C0D6, r4  ; XREF OUT: 0x0000C0D6:byte_C0D6
  FFF1F2F3  F55601            btst    #6, 1[r5].b
  FFF1F2F6  FCDB52            scgeu.l r5
  FFF1F2F9  FEC541            movu.b  [r5, r4], r1
  FFF1F2FC  6614              mov.l   #1, r4
  FFF1F2FE  6623              mov.l   #2, r3
  FFF1F300  6602              mov.l   #0, r2
  FFF1F302  055CB9FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1F306  3983FF            bsr.w   sub_FFF1F289  ; XREF OUT: 0xFFF1F289:sub_FFF1F289
  FFF1F309  754246            mov.l   #46h, r2 ; 'F'
  FFF1F30C  6631              mov.l   #3, r1
  FFF1F30E  05D15B00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF1F312  6641              mov.l   #4, r1
  FFF1F314  02                rts
