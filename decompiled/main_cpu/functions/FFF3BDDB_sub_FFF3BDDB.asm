; ============================================================================
; Function: sub_FFF3BDDB
; Address:  0xFFF3BDDB - 0xFFF3BE02 (size=39 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1EB20 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1FBDE (sub_FFF1FBD2) [Code_Near_Call]
;   <- 0xFFF1FC0B (sub_FFF1FC03) [Code_Near_Call]
; ============================================================================

sub_FFF3BDDB:
  ; XREF IN: 0xFFF1EB20(Code_Near_Call), 0xFFF1FBDE(Code_Near_Call), 0xFFF1FC0B(Code_Near_Call)
  FFF3BDDB  5F11              movu.w  r1, r1
  FFF3BDDD  6604              mov.l   #0, r4
  FFF3BDDF  755126            cmp     #26h, r1 ; '&'
  FFF3BDE2  211D              bne.b   loc_FFF3BDFF  ; XREF OUT: 0xFFF3BDFF:loc_FFF3BDFF
  FFF3BDE4  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF3BDEA  5C35              movu.w  [r3], r5
  FFF3BDEC  7555AC            cmp     #-54h, r5
  FFF3BDEF  200E              beq.b   loc_FFF3BDFD  ; XREF OUT: 0xFFF3BDFD:loc_FFF3BDFD
  FFF3BDF1  7555AD            cmp     #-53h, r5
  FFF3BDF4  11                beq.s   loc_FFF3BDFD  ; XREF OUT: 0xFFF3BDFD:loc_FFF3BDFD
  FFF3BDF5  7555AE            cmp     #-52h, r5
  FFF3BDF8  15                beq.s   loc_FFF3BDFD  ; XREF OUT: 0xFFF3BDFD:loc_FFF3BDFD
  FFF3BDF9  7555AF            cmp     #-51h, r5
  FFF3BDFC  1B                bne.s   loc_FFF3BDFF  ; XREF OUT: 0xFFF3BDFF:loc_FFF3BDFF
loc_FFF3BDFD:
  ; XREF IN: 0xFFF3BDEF(Code_Near_Jump), 0xFFF3BDF4(Code_Near_Jump), 0xFFF3BDF8(Code_Near_Jump)
  FFF3BDFD  6614              mov.l   #1, r4
loc_FFF3BDFF:
  ; XREF IN: 0xFFF3BDE2(Code_Near_Jump), 0xFFF3BDFC(Code_Near_Jump)
  FFF3BDFF  EF41              mov.l   r4, r1
  FFF3BE01  02                rts
