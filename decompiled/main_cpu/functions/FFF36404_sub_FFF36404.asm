; ============================================================================
; Function: sub_FFF36404
; Address:  0xFFF36404 - 0xFFF3641A (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36471 (sub_FFF3642E) [Code_Near_Call]
; ============================================================================

sub_FFF36404:
  ; XREF IN: 0xFFF36471(Code_Near_Call)
  FFF36404  FB4284070000      mov.l   #byte_784, r4  ; XREF OUT: 0x00000784:byte_784
  FFF3640A  5845              movu.b  [r4], r5
  FFF3640C  FB42A9D50000      mov.l   #byte_D5A9, r4  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF36412  F441              btst    #1, [r4].b
  FFF36414  13                beq.s   loc_FFF36417  ; XREF OUT: 0xFFF36417:loc_FFF36417
  FFF36415  6605              mov.l   #0, r5
loc_FFF36417:
  ; XREF IN: 0xFFF36414(Code_Near_Jump)
  FFF36417  5F51              movu.w  r5, r1
  FFF36419  02                rts
