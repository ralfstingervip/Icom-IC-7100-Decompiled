; ============================================================================
; Function: sub_FFF47935
; Address:  0xFFF47935 - 0xFFF47967 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47119 (sub_FFF470BC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF473DE (sub_FFF473DE) [Code_Near_Call]
;   -> 0xFFF464C3 (sub_FFF464C3) [Code_Near_Call]
;   -> 0xFFF4A252 (sub_FFF4A252) [Code_Near_Jump]
; ============================================================================

sub_FFF47935:
  ; XREF IN: 0xFFF47119(Code_Near_Call)
  FFF47935  39A9FA            bsr.w   sub_FFF473DE  ; XREF OUT: 0xFFF473DE:sub_FFF473DE
  FFF47938  6101              cmp     #0, r1
  FFF4793A  202C              beq.b   loc_FFF47966  ; XREF OUT: 0xFFF47966:loc_FFF47966
  FFF4793C  FB5238E40000      mov.l   #byte_E438, r5  ; XREF OUT: 0x0000E438:byte_E438
  FFF47942  F456              btst    #6, [r5].b
  FFF47944  2022              beq.b   loc_FFF47966  ; XREF OUT: 0xFFF47966:loc_FFF47966
  FFF47946  FB52D03F0000      mov.l   #byte_3FD0, r5  ; XREF OUT: 0x00003FD0:byte_3FD0
  FFF4794C  5C55              movu.w  [r5], r5
  FFF4794E  6105              cmp     #0, r5
  FFF47950  2116              bne.b   loc_FFF47966  ; XREF OUT: 0xFFF47966:loc_FFF47966
  FFF47952  FB52CC3F0000      mov.l   #byte_3FCC, r5  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF47958  5C55              movu.w  [r5], r5
  FFF4795A  6105              cmp     #0, r5
  FFF4795C  1A                bne.s   loc_FFF47966  ; XREF OUT: 0xFFF47966:loc_FFF47966
  FFF4795D  6611              mov.l   #1, r1
  FFF4795F  0564EBFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF47963  38EF28            bra.w   sub_FFF4A252  ; XREF OUT: 0xFFF4A252:sub_FFF4A252
loc_FFF47966:
  ; XREF IN: 0xFFF4793A(Code_Near_Jump), 0xFFF47944(Code_Near_Jump), 0xFFF47950(Code_Near_Jump), 0xFFF4795C(Code_Near_Jump)
  FFF47966  02                rts
