; ============================================================================
; Function: sub_FFF3AD28
; Address:  0xFFF3AD28 - 0xFFF3AD60 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3AD76 (sub_FFF3AD60) [Code_Near_Call]
;   <- 0xFFF3F0C0 (sub_FFF3EFFB) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3AC5E (sub_FFF3AC5E) [Code_Near_Call]
;   -> 0xFFF3AC5E (sub_FFF3AC5E) [Code_Near_Jump]
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF3AC31 (sub_FFF3AC31) [Code_Near_Jump]
; ============================================================================

sub_FFF3AD28:
  ; XREF IN: 0xFFF3AD76(Code_Near_Call), 0xFFF3F0C0(Code_Near_Call)
  FFF3AD28  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AD2E  B94D              movu.w  0Ah[r4], r5
  FFF3AD30  755517            cmp     #17h, r5
  FFF3AD33  212C              bne.b   loc_FFF3AD5F  ; XREF OUT: 0xFFF3AD5F:loc_FFF3AD5F
  FFF3AD35  6612              mov.l   #1, r2
  FFF3AD37  6601              mov.l   #0, r1
  FFF3AD39  3925FF            bsr.w   sub_FFF3AC5E  ; XREF OUT: 0xFFF3AC5E:sub_FFF3AC5E
  FFF3AD3C  6111              cmp     #1, r1
  FFF3AD3E  211B              bne.b   loc_FFF3AD59  ; XREF OUT: 0xFFF3AD59:loc_FFF3AD59
  FFF3AD40  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AD46  5845              movu.b  [r4], r5
  FFF3AD48  6601              mov.l   #0, r1
  FFF3AD4A  6105              cmp     #0, r5
  FFF3AD4C  10                beq.s   loc_FFF3AD54  ; XREF OUT: 0xFFF3AD54:loc_FFF3AD54
  FFF3AD4D  B04D              movu.b  1[r4], r5
  FFF3AD4F  6105              cmp     #0, r5
  FFF3AD51  13                beq.s   loc_FFF3AD54  ; XREF OUT: 0xFFF3AD54:loc_FFF3AD54
  FFF3AD52  6611              mov.l   #1, r1
loc_FFF3AD54:
  ; XREF IN: 0xFFF3AD4C(Code_Near_Jump), 0xFFF3AD51(Code_Near_Jump)
  FFF3AD54  6602              mov.l   #0, r2
  FFF3AD56  3808FF            bra.w   sub_FFF3AC5E  ; XREF OUT: 0xFFF3AC5E:sub_FFF3AC5E
loc_FFF3AD59:
  ; XREF IN: 0xFFF3AD3E(Code_Near_Jump)
  FFF3AD59  397EFF            bsr.w   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
  FFF3AD5C  38D5FE            bra.w   sub_FFF3AC31  ; XREF OUT: 0xFFF3AC31:sub_FFF3AC31
loc_FFF3AD5F:
  ; XREF IN: 0xFFF3AD33(Code_Near_Jump)
  FFF3AD5F  02                rts
