; ============================================================================
; Function: sub_FFF5B197
; Address:  0xFFF5B197 - 0xFFF5B1A0 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3CD2A (sub_FFF3CD22) [Code_Near_Call]
;   <- 0xFFF5455F (sub_FFF54541) [Code_Near_Call]
; ============================================================================

sub_FFF5B197:
  ; XREF IN: 0xFFF3CD2A(Code_Near_Call), 0xFFF5455F(Code_Near_Call)
  FFF5B197  FB5232690000      mov.l   #byte_6932, r5  ; XREF OUT: 0x00006932:byte_6932
  FFF5B19D  D351              mov.w   r1, [r5]
  FFF5B19F  02                rts
