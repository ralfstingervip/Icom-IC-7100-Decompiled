; ============================================================================
; Function: sub_FFF55E6A
; Address:  0xFFF55E6A - 0xFFF55E94 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34965 (sub_FFF34916) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5B74F (sub_FFF5B74F) [Code_Near_Call]
;   -> 0xFFF55CC7 (sub_FFF55CC7) [Code_Near_Call]
;   -> 0xFFF55069 (sub_FFF55069) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF55E6A:
  ; XREF IN: 0xFFF34965(Code_Near_Call)
  FFF55E6A  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55E70  B0D3              movu.b  2[r5], r3
  FFF55E72  B0DA              movu.b  3[r5], r2
  FFF55E74  B059              movu.b  1[r5], r1
  FFF55E76  05D95800          bsr.a   sub_FFF5B74F  ; XREF OUT: 0xFFF5B74F:sub_FFF5B74F
  FFF55E7A  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55E80  EF12              mov.l   r1, r2
  FFF55E82  80D1              mov.b   r1, 2[r5]
  FFF55E84  FB127CF20000      mov.l   #byte_F27C, r1  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF55E8A  393DFE            bsr.w   sub_FFF55CC7  ; XREF OUT: 0xFFF55CC7:sub_FFF55CC7
  FFF55E8D  39DCF1            bsr.w   sub_FFF55069  ; XREF OUT: 0xFFF55069:sub_FFF55069
  FFF55E90  04787FFF          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
