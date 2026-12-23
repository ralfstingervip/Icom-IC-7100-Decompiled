; ============================================================================
; Function: sub_FFF34F69
; Address:  0xFFF34F69 - 0xFFF34FB0 (size=71 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF68A82 (sub_FFF68976) [Code_Near_Call]
;   <- 0xFFF68AA8 (sub_FFF68976) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF34CF1 (sub_FFF34CF1) [Code_Near_Call]
; ============================================================================

sub_FFF34F69:
  ; XREF IN: 0xFFF68A82(Code_Near_Call), 0xFFF68AA8(Code_Near_Call)
  FFF34F69  7EA6              push.l  r6
  FFF34F6B  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF34F71  B251              movu.b  8[r5], r1
  FFF34F73  64F1              and     #0Fh, r1
  FFF34F75  6181              cmp     #8, r1
  FFF34F77  2112              bne.b   loc_FFF34F89  ; XREF OUT: 0xFFF34F89:loc_FFF34F89
  FFF34F79  FB52CC3F0000      mov.l   #byte_3FCC, r5  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF34F7F  5C55              movu.w  [r5], r5
  FFF34F81  6611              mov.l   #1, r1
  FFF34F83  6105              cmp     #0, r5
  FFF34F85  2023              beq.b   loc_FFF34FA8  ; XREF OUT: 0xFFF34FA8:loc_FFF34FA8
  FFF34F87  2E26              bra.b   loc_FFF34FAD  ; XREF OUT: 0xFFF34FAD:loc_FFF34FAD
loc_FFF34F89:
  ; XREF IN: 0xFFF34F77(Code_Near_Jump)
  FFF34F89  3968FD            bsr.w   sub_FFF34CF1  ; XREF OUT: 0xFFF34CF1:sub_FFF34CF1
  FFF34F8C  754655            mov.l   #55h, r6 ; 'U'
  FFF34F8F  6101              cmp     #0, r1
  FFF34F91  14                beq.s   loc_FFF34F95  ; XREF OUT: 0xFFF34F95:loc_FFF34F95
  FFF34F92  75462A            mov.l   #2Ah, r6 ; '*'
loc_FFF34F95:
  ; XREF IN: 0xFFF34F91(Code_Near_Jump)
  FFF34F95  FB52BED50000      mov.l   #byte_D5BE, r5  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF34F9B  4456              cmp     [r5], r6
  FFF34F9D  2A0B              bgt.b   loc_FFF34FA8  ; XREF OUT: 0xFFF34FA8:loc_FFF34FA8
  FFF34F9F  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF34FA5  5841              movu.b  [r4], r1
  FFF34FA7  0E                bra.s   loc_FFF34FAD  ; XREF OUT: 0xFFF34FAD:loc_FFF34FAD
loc_FFF34FA8:
  ; XREF IN: 0xFFF34F85(Code_Near_Jump), 0xFFF34F9D(Code_Near_Jump)
  FFF34FA8  6601              mov.l   #0, r1
  FFF34FAA  3F6601            rtsd    #4, r6-r6
loc_FFF34FAD:
  ; XREF IN: 0xFFF34F87(Code_Near_Jump), 0xFFF34FA7(Code_Near_Jump)
  FFF34FAD  3F6601            rtsd    #4, r6-r6
