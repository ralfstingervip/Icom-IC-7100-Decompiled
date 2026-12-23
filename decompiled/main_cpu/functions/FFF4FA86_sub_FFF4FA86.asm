; ============================================================================
; Function: sub_FFF4FA86
; Address:  0xFFF4FA86 - 0xFFF4FA8F (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF121F1 (sub_FFF121E0) [Code_Near_Call]
; ============================================================================

sub_FFF4FA86:
  ; XREF IN: 0xFFF121F1(Code_Near_Call)
  FFF4FA86  FB52343F0000      mov.l   #byte_3F34, r5  ; XREF OUT: 0x00003F34:byte_3F34
  FFF4FA8C  EC51              mov.l   [r5], r1
  FFF4FA8E  02                rts
