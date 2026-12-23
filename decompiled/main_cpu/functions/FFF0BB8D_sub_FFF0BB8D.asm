; ============================================================================
; Function: sub_FFF0BB8D
; Address:  0xFFF0BB8D - 0xFFF0BBB4 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BBC4 (sub_FFF0BBB4) [Code_Near_Call]
; ============================================================================

sub_FFF0BB8D:
  ; XREF IN: 0xFFF0BBC4(Code_Near_Call)
  FFF0BB8D  5B11              movu.b  r1, r1
  FFF0BB8F  FB52E0D4F7FF      mov.l   #unk_FFF7D4E0, r5  ; XREF OUT: 0xFFF7D4E0:unk_FFF7D4E0
  FFF0BB95  6C41              shll    #4, r1
  FFF0BB97  4B15              add     r1, r5
  FFF0BB99  6603              mov.l   #0, r3
  FFF0BB9B  F453              btst    #3, [r5].b
  FFF0BB9D  200F              beq.b   loc_FFF0BBAC  ; XREF OUT: 0xFFF0BBAC:loc_FFF0BBAC
  FFF0BB9F  FB2282B90000      mov.l   #byte_B982, r2  ; XREF OUT: 0x0000B982:byte_B982
  FFF0BBA5  5A24B105          movu.b  5B1h[r2], r4
  FFF0BBA9  6104              cmp     #0, r4
  FFF0BBAB  1C                bne.s   loc_FFF0BBAF  ; XREF OUT: 0xFFF0BBAF:loc_FFF0BBAF
loc_FFF0BBAC:
  ; XREF IN: 0xFFF0BB9D(Code_Near_Jump)
  FFF0BBAC  F452              btst    #2, [r5].b
  FFF0BBAE  13                beq.s   loc_FFF0BBB1  ; XREF OUT: 0xFFF0BBB1:loc_FFF0BBB1
loc_FFF0BBAF:
  ; XREF IN: 0xFFF0BBAB(Code_Near_Jump)
  FFF0BBAF  6613              mov.l   #1, r3
loc_FFF0BBB1:
  ; XREF IN: 0xFFF0BBAE(Code_Near_Jump)
  FFF0BBB1  EF31              mov.l   r3, r1
  FFF0BBB3  02                rts
