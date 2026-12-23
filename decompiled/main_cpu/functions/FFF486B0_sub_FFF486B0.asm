; ============================================================================
; Function: sub_FFF486B0
; Address:  0xFFF486B0 - 0xFFF486BB (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF55F7E (sub_FFF55F6A) [Code_Near_Call]
;   <- 0xFFF55FCD (sub_FFF55F6A) [Code_Near_Call]
; ============================================================================

sub_FFF486B0:
  ; XREF IN: 0xFFF55F7E(Code_Near_Call), 0xFFF55FCD(Code_Near_Call)
  FFF486B0  FB221A0B0000      mov.l   #byte_B1A, r2  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF486B6  6663              mov.l   #6, r3
  FFF486B8  7F8F              smovf
  FFF486BA  02                rts
