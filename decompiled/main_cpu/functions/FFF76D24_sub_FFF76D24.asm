; ============================================================================
; Function: sub_FFF76D24
; Address:  0xFFF76D24 - 0xFFF76D3E (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF76D42 (sub_FFF76D3E) [Code_Near_Jump]
;   <- 0xFFF76F72 (sub_FFF76F5E) [Code_Near_Call]
; ============================================================================

sub_FFF76D24:
  ; XREF IN: 0xFFF76D42(Code_Near_Jump), 0xFFF76F72(Code_Near_Call)
  FFF76D24  FB32EC2B0000      mov.l   #byte_2BEC, r3  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76D2A  EC35              mov.l   [r3], r5
  FFF76D2C  EF14              mov.l   r1, r4
  FFF76D2E  AAD9              mov.l   2Ch[r5], r1
  FFF76D30  0F                bra.s   loc_FFF76D37  ; XREF OUT: 0xFFF76D37:loc_FFF76D37
loc_FFF76D31:
  ; XREF IN: 0xFFF76D39(Code_Near_Jump)
  FFF76D31  068414            cmp     [r1].l, r4
  FFF76D34  11                beq.s   loc_FFF76D3D  ; XREF OUT: 0xFFF76D3D:loc_FFF76D3D
  FFF76D35  A919              mov.l   14h[r1], r1
loc_FFF76D37:
  ; XREF IN: 0xFFF76D30(Code_Near_Jump)
  FFF76D37  6101              cmp     #0, r1
  FFF76D39  21F8              bne.b   loc_FFF76D31  ; XREF OUT: 0xFFF76D31:loc_FFF76D31
  FFF76D3B  6601              mov.l   #0, r1
loc_FFF76D3D:
  ; XREF IN: 0xFFF76D34(Code_Near_Jump)
  FFF76D3D  02                rts
