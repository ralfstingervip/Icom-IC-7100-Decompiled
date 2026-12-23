; ============================================================================
; Function: sub_FFF3579A
; Address:  0xFFF3579A - 0xFFF357BA (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D250 (sub_FFF3D233) [Code_Near_Call]
; ============================================================================

sub_FFF3579A:
  ; XREF IN: 0xFFF3D250(Code_Near_Call)
  FFF3579A  FB5236340000      mov.l   #byte_3436, r5  ; XREF OUT: 0x00003436:byte_3436
  FFF357A0  5C53              movu.w  [r5], r3
  FFF357A2  FB4216CCF8FF      mov.l   #unk_FFF8CC16, r4  ; XREF OUT: 0xFFF8CC16:unk_FFF8CC16
  FFF357A8  6601              mov.l   #0, r1
loc_FFF357AA:
  ; XREF IN: 0xFFF357B7(Code_Near_Jump)
  FFF357AA  FD3945            movu.w  [r4+], r5
  FFF357AD  4753              cmp     r5, r3
  FFF357AF  290A              blt.b   loc_FFF357B9  ; XREF OUT: 0xFFF357B9:loc_FFF357B9
  FFF357B1  6211              add     #1, r1
  FFF357B3  5B11              movu.b  r1, r1
  FFF357B5  61F1              cmp     #0Fh, r1
  FFF357B7  29F3              blt.b   loc_FFF357AA  ; XREF OUT: 0xFFF357AA:loc_FFF357AA
loc_FFF357B9:
  ; XREF IN: 0xFFF357AF(Code_Near_Jump)
  FFF357B9  02                rts
