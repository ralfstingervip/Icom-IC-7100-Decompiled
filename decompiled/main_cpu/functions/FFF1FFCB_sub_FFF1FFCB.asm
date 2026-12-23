; ============================================================================
; Function: sub_FFF1FFCB
; Address:  0xFFF1FFCB - 0xFFF1FFF1 (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4B361 (sub_FFF4B361) [Code_Near_Call]
; ============================================================================

sub_FFF1FFCB:
  ; XREF IN: 0xFFF7F814(Data_Offset)
  FFF1FFCB  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FFD1  F456              btst    #6, [r5].b
  FFF1FFD3  FCDB22            scgeu.l r2
  FFF1FFD6  6611              mov.l   #1, r1
  FFF1FFD8  0589B302          bsr.a   sub_FFF4B361  ; XREF OUT: 0xFFF4B361:sub_FFF4B361
  FFF1FFDC  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FFE2  F456              btst    #6, [r5].b
  FFF1FFE4  1A                bne.s   loc_FFF1FFEE  ; XREF OUT: 0xFFF1FFEE:loc_FFF1FFEE
  FFF1FFE5  6101              cmp     #0, r1
  FFF1FFE7  14                beq.s   loc_FFF1FFEB  ; XREF OUT: 0xFFF1FFEB:loc_FFF1FFEB
  FFF1FFE8  6611              mov.l   #1, r1
  FFF1FFEA  02                rts
loc_FFF1FFEB:
  ; XREF IN: 0xFFF1FFE7(Code_Near_Jump)
  FFF1FFEB  6621              mov.l   #2, r1
  FFF1FFED  02                rts
loc_FFF1FFEE:
  ; XREF IN: 0xFFF1FFE4(Code_Near_Jump)
  FFF1FFEE  6601              mov.l   #0, r1
  FFF1FFF0  02                rts
