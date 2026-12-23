; ============================================================================
; Function: sub_FFF0B5AD
; Address:  0xFFF0B5AD - 0xFFF0B5E2 (size=53 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
; ============================================================================

sub_FFF0B5AD:
  ; XREF IN: 0xFFF7DB58(Data_Offset)
  FFF0B5AD  6E67              pushm   r6-r7
  FFF0B5AF  FB72C1D50000      mov.l   #byte_D5C1, r7  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B5B5  EF16              mov.l   r1, r6
  FFF0B5B7  B171              movu.b  4[r7], r1
  FFF0B5B9  64F1              and     #0Fh, r1
  FFF0B5BB  05032F00          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF0B5BF  6605              mov.l   #0, r5
  FFF0B5C1  6101              cmp     #0, r1
  FFF0B5C3  17                beq.s   loc_FFF0B5CA  ; XREF OUT: 0xFFF0B5CA:loc_FFF0B5CA
  FFF0B5C4  F57705            btst    #7, 5[r7].b
  FFF0B5C7  FCDB52            scgeu.l r5
loc_FFF0B5CA:
  ; XREF IN: 0xFFF0B5C3(Code_Near_Jump)
  FFF0B5CA  FD2065            mov.b   r5, [r6+]
  FFF0B5CD  6105              cmp     #0, r5
  FFF0B5CF  12                beq.s   loc_FFF0B5D9  ; XREF OUT: 0xFFF0B5D9:loc_FFF0B5D9
  FFF0B5D0  B175              movu.b  4[r7], r5
  FFF0B5D2  6845              shlr    #4, r5
  FFF0B5D4  6215              add     #1, r5
  FFF0B5D6  C365              mov.b   r5, [r6]
  FFF0B5D8  0C                bra.s   loc_FFF0B5DC  ; XREF OUT: 0xFFF0B5DC:loc_FFF0B5DC
loc_FFF0B5D9:
  ; XREF IN: 0xFFF0B5CF(Code_Near_Jump)
  FFF0B5D9  F86400            mov.b   #0, [r6]
loc_FFF0B5DC:
  ; XREF IN: 0xFFF0B5D8(Code_Near_Jump)
  FFF0B5DC  716101            add     #1, r6, r1
  FFF0B5DF  3F6702            rtsd    #8, r6-r7
