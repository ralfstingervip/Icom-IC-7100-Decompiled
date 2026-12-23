; ============================================================================
; Function: sub_FFF39EB9
; Address:  0xFFF39EB9 - 0xFFF39EDF (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08187 (sub_FFF08159) [Code_Near_Call]
;   <- 0xFFF39E9F (sub_FFF39E5C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3A11E (sub_FFF3A11E) [Code_Near_Jump]
; ============================================================================

sub_FFF39EB9:
  ; XREF IN: 0xFFF08187(Code_Near_Call), 0xFFF39E9F(Code_Near_Call)
  FFF39EB9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF39EBF  F054              bset    #4, [r5].b
  FFF39EC1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39EC7  F55732            btst    #7, 32h[r5].b
  FFF39ECA  2014              beq.b   loc_FFF39EDE  ; XREF OUT: 0xFFF39EDE:loc_FFF39EDE
  FFF39ECC  595432            movu.b  32h[r5], r4
  FFF39ECF  FDD945            shll    #19h, r4, r5
  FFF39ED2  69C5              shlr    #1Ch, r5
  FFF39ED4  6435              and     #3, r5
  FFF39ED6  6105              cmp     #0, r5
  FFF39ED8  1E                bne.s   loc_FFF39EDE  ; XREF OUT: 0xFFF39EDE:loc_FFF39EDE
  FFF39ED9  6611              mov.l   #1, r1
  FFF39EDB  384302            bra.w   sub_FFF3A11E  ; XREF OUT: 0xFFF3A11E:sub_FFF3A11E
loc_FFF39EDE:
  ; XREF IN: 0xFFF39ECA(Code_Near_Jump), 0xFFF39ED8(Code_Near_Jump)
  FFF39EDE  02                rts
