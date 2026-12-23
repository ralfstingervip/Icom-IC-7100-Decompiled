; ============================================================================
; Function: sub_FFF3EAB4
; Address:  0xFFF3EAB4 - 0xFFF3EADF (size=43 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2AC6E (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2ACCE (sub_FFF2ACBA) [Code_Near_Call]
; ============================================================================

sub_FFF3EAB4:
  ; XREF IN: 0xFFF2AC6E(Code_Near_Call), 0xFFF2ACCE(Code_Near_Call)
  FFF3EAB4  FB220BD40000      mov.l   #byte_D40B, r2  ; XREF OUT: 0x0000D40B:byte_D40B
  FFF3EABA  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EAC0  754349            mov.l   #49h, r3 ; 'I'
  FFF3EAC3  7F8F              smovf
  FFF3EAC5  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3EACB  FB22BBBD0000      mov.l   #byte_BDBB, r2  ; XREF OUT: 0x0000BDBB:byte_BDBB
  FFF3EAD1  754318            mov.l   #18h, r3
  FFF3EAD4  7F8F              smovf
  FFF3EAD6  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EADC  F05F              bclr    #7, [r5].b
  FFF3EADE  02                rts
