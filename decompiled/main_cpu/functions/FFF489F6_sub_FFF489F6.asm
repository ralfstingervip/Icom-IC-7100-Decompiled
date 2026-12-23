; ============================================================================
; Function: sub_FFF489F6
; Address:  0xFFF489F6 - 0xFFF48A01 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4A684 (sub_FFF4A675) [Code_Near_Call]
;   <- 0xFFF5467A (sub_FFF54641) [Code_Near_Call]
; ============================================================================

sub_FFF489F6:
  ; XREF IN: 0xFFF4A684(Code_Near_Call), 0xFFF5467A(Code_Near_Call)
  FFF489F6  FB22B30B0000      mov.l   #byte_BB3, r2  ; XREF OUT: 0x00000BB3:byte_BB3
  FFF489FC  66A3              mov.l   #0Ah, r3
  FFF489FE  7F8F              smovf
  FFF48A00  02                rts
