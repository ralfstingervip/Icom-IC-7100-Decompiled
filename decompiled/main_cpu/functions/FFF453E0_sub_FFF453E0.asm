; ============================================================================
; Function: sub_FFF453E0
; Address:  0xFFF453E0 - 0xFFF453F9 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4E67F (sub_FFF4E675) [Code_Near_Jump]
;   <- 0xFFF4E6A0 (sub_FFF4E683) [Code_Near_Call]
; ============================================================================

sub_FFF453E0:
  ; XREF IN: 0xFFF4E67F(Code_Near_Jump), 0xFFF4E6A0(Code_Near_Call)
  FFF453E0  FB32B4DC0000      mov.l   #byte_DCB4, r3  ; XREF OUT: 0x0000DCB4:byte_DCB4
  FFF453E6  5B11              movu.b  r1, r1
  FFF453E8  453101            cmp     1[r3], r1
  FFF453EB  200D              beq.b   loc_FFF453F8  ; XREF OUT: 0xFFF453F8:loc_FFF453F8
  FFF453ED  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF453F3  F15702            bset    #7, 2[r5].b
  FFF453F6  8039              mov.b   r1, 1[r3]
loc_FFF453F8:
  ; XREF IN: 0xFFF453EB(Code_Near_Jump)
  FFF453F8  02                rts
