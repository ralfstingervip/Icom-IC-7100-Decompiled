; ============================================================================
; Function: sub_FFF51475
; Address:  0xFFF51475 - 0xFFF5147E (size=9 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3B54E (sub_FFF3B52D) [Code_Near_Call]
;   <- 0xFFF3B742 (sub_FFF3B71C) [Code_Near_Call]
;   <- 0xFFF3B7F7 (sub_FFF3B7D1) [Code_Near_Call]
;   <- 0xFFF3B8E4 (sub_FFF3B8C3) [Code_Near_Call]
; ============================================================================

sub_FFF51475:
  ; XREF IN: 0xFFF3B54E(Code_Near_Call), 0xFFF3B742(Code_Near_Call), 0xFFF3B7F7(Code_Near_Call), 0xFFF3B8E4(Code_Near_Call)
  FFF51475  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5147B  B341              movu.b  0Ch[r4], r1
  FFF5147D  02                rts
