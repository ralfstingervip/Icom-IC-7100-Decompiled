; ============================================================================
; Function: sub_FFF45EE3
; Address:  0xFFF45EE3 - 0xFFF45F0B (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF45F67 (sub_FFF45F56) [Code_Near_Call]
;   <- 0xFFF45FA7 (sub_FFF45F85) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF45D3A (sub_FFF45D3A) [Code_Near_Call]
; ============================================================================

sub_FFF45EE3:
  ; XREF IN: 0xFFF45F67(Code_Near_Call), 0xFFF45FA7(Code_Near_Call)
  FFF45EE3  EF15              mov.l   r1, r5
  FFF45EE5  5B23              movu.b  r2, r3
  FFF45EE7  FBF272370000      mov.l   #byte_3772, r15  ; XREF OUT: 0x00003772:byte_3772
  FFF45EED  D7F301            mov.w   r3, 2[r15]
  FFF45EF0  FB122DDC0000      mov.l   #byte_DC2D, r1  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45EF6  EF52              mov.l   r5, r2
  FFF45EF8  7F8F              smovf
  FFF45EFA  3940FE            bsr.w   sub_FFF45D3A  ; XREF OUT: 0xFFF45D3A:sub_FFF45D3A
loc_FFF45EFD:
  ; XREF IN: 0xFFF45F08(Code_Near_Jump)
  FFF45EFD  FBF272370000      mov.l   #byte_3772, r15  ; XREF OUT: 0x00003772:byte_3772
  FFF45F03  59F564            movu.b  64h[r15], r5
  FFF45F06  6105              cmp     #0, r5
  FFF45F08  21F5              bne.b   loc_FFF45EFD  ; XREF OUT: 0xFFF45EFD:loc_FFF45EFD
  FFF45F0A  02                rts
