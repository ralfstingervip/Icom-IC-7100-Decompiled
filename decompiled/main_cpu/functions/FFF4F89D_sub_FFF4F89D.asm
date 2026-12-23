; ============================================================================
; Function: sub_FFF4F89D
; Address:  0xFFF4F89D - 0xFFF4F8B7 (size=26 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4F715 (sub_FFF4F617) [Code_Near_Call]
;   <- 0xFFF4FB54 (sub_FFF4FAE6) [Code_Near_Call]
;   <- 0xFFF50B9F (sub_FFF50B97) [Code_Near_Call]
; ============================================================================

sub_FFF4F89D:
  ; XREF IN: 0xFFF4F715(Code_Near_Call), 0xFFF4FB54(Code_Near_Call), 0xFFF50B9F(Code_Near_Call)
  FFF4F89D  FB52323E0000      mov.l   #byte_3E32, r5  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4F8A3  F053              bset    #3, [r5].b
  FFF4F8A5  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4F8AB  F055              bset    #5, [r5].b
  FFF4F8AD  FB52443F0000      mov.l   #byte_3F44, r5  ; XREF OUT: 0x00003F44:byte_3F44
  FFF4F8B3  F85400            mov.b   #0, [r5]
  FFF4F8B6  02                rts
