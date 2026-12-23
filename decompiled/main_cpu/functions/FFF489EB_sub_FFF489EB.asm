; ============================================================================
; Function: sub_FFF489EB
; Address:  0xFFF489EB - 0xFFF489F6 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4A67E (sub_FFF4A675) [Code_Near_Call]
;   <- 0xFFF54673 (sub_FFF54641) [Code_Near_Call]
; ============================================================================

sub_FFF489EB:
  ; XREF IN: 0xFFF4A67E(Code_Near_Call), 0xFFF54673(Code_Near_Call)
  FFF489EB  FB22AA0B0000      mov.l   #byte_BAA, r2  ; XREF OUT: 0x00000BAA:byte_BAA
  FFF489F1  6693              mov.l   #9, r3
  FFF489F3  7F8F              smovf
  FFF489F5  02                rts
