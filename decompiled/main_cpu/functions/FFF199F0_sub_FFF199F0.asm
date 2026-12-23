; ============================================================================
; Function: sub_FFF199F0
; Address:  0xFFF199F0 - 0xFFF19A04 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19969 (sub_FFF19934) [Code_Near_Call]
; ============================================================================

sub_FFF199F0:
  ; XREF IN: 0xFFF19969(Code_Near_Call)
  FFF199F0  FB4247AA0000      mov.l   #byte_AA47, r4  ; XREF OUT: 0x0000AA47:byte_AA47
  FFF199F6  5845              movu.b  [r4], r5
  FFF199F8  6105              cmp     #0, r5
  FFF199FA  1E                bne.s   loc_FFF19A00  ; XREF OUT: 0xFFF19A00:loc_FFF19A00
  FFF199FB  B04D              movu.b  1[r4], r5
  FFF199FD  6105              cmp     #0, r5
  FFF199FF  14                beq.s   loc_FFF19A03  ; XREF OUT: 0xFFF19A03:loc_FFF19A03
loc_FFF19A00:
  ; XREF IN: 0xFFF199FA(Code_Near_Jump)
  FFF19A00  F84500            mov.w   #0, [r4]
loc_FFF19A03:
  ; XREF IN: 0xFFF199FF(Code_Near_Jump)
  FFF19A03  02                rts
