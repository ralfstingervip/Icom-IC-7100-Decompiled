; ============================================================================
; Function: sub_FFF45522
; Address:  0xFFF45522 - 0xFFF4552D (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF464E1 (sub_FFF46159) [Code_Near_Call]
; ============================================================================

sub_FFF45522:
  ; XREF IN: 0xFFF464E1(Code_Near_Call)
  FFF45522  FB220DDC0000      mov.l   #byte_DC0D, r2  ; XREF OUT: 0x0000DC0D:byte_DC0D
  FFF45528  6663              mov.l   #6, r3
  FFF4552A  7F8F              smovf
  FFF4552C  02                rts
