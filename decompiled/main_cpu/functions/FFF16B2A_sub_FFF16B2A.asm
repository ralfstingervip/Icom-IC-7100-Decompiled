; ============================================================================
; Function: sub_FFF16B2A
; Address:  0xFFF16B2A - 0xFFF16B6C (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23C8B (sub_FFF23C03) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF16EA9 (sub_FFF16EA9) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF16B2A:
  ; XREF IN: 0xFFF23C8B(Code_Near_Call)
  FFF16B2A  FB2248060000      mov.l   #byte_648, r2  ; XREF OUT: 0x00000648:byte_648
  FFF16B30  B1A5              movu.b  6[r2], r5
  FFF16B32  6105              cmp     #0, r5
  FFF16B34  1C                bne.s   loc_FFF16B38  ; XREF OUT: 0xFFF16B38:loc_FFF16B38
  FFF16B35  3C2601            mov.b   #1, 6[r2]
loc_FFF16B38:
  ; XREF IN: 0xFFF16B34(Code_Near_Jump)
  FFF16B38  B22D              movu.b  9[r2], r5
  FFF16B3A  6185              cmp     #8, r5
  FFF16B3C  210D              bne.b   loc_FFF16B49  ; XREF OUT: 0xFFF16B49:loc_FFF16B49
  FFF16B3E  B1AD              movu.b  7[r2], r5
  FFF16B40  6105              cmp     #0, r5
  FFF16B42  1F                bne.s   loc_FFF16B49  ; XREF OUT: 0xFFF16B49:loc_FFF16B49
  FFF16B43  3C2701            mov.b   #1, 7[r2]
  FFF16B46  3C2500            mov.b   #0, 5[r2]
loc_FFF16B49:
  ; XREF IN: 0xFFF16B3C(Code_Near_Jump), 0xFFF16B42(Code_Near_Jump)
  FFF16B49  EC24              mov.l   [r2], r4
  FFF16B4B  FB3238ADF9FF      mov.l   #unk_FFF9AD38, r3  ; XREF OUT: 0xFFF9AD38:unk_FFF9AD38
  FFF16B51  492405            add     5[r2], r4
  FFF16B54  5B11              movu.b  r1, r1
  FFF16B56  FEC135            movu.b  [r1, r3], r5
  FFF16B59  6611              mov.l   #1, r1
  FFF16B5B  C345              mov.b   r5, [r4]
  FFF16B5D  394C03            bsr.w   sub_FFF16EA9  ; XREF OUT: 0xFFF16EA9:sub_FFF16EA9
  FFF16B60  6601              mov.l   #0, r1
  FFF16B62  3925DA            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF16B65  05A37203          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16B69  6611              mov.l   #1, r1
  FFF16B6B  02                rts
