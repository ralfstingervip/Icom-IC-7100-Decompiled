; ============================================================================
; Function: sub_FFF03DED
; Address:  0xFFF03DED - 0xFFF03E0F (size=34 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF197E9 (sub_FFF197E9) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03DED:
  ; XREF IN: 0xFFF7D000(Data_Offset)
  FFF03DED  7EA6              push.l  r6
  FFF03DEF  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF03DF5  B05E              movu.b  1[r5], r6
  FFF03DF7  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03DFD  B8D1              movu.w  4[r5], r1
  FFF03DFF  39F9FA            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03E02  C316              mov.b   r6, [r1]
  FFF03E04  05E55901          bsr.a   sub_FFF197E9  ; XREF OUT: 0xFFF197E9:sub_FFF197E9
  FFF03E08  6611              mov.l   #1, r1
  FFF03E0A  7EB6              pop     r6
  FFF03E0C  38F009            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
