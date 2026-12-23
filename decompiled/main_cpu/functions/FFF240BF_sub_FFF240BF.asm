; ============================================================================
; Function: sub_FFF240BF
; Address:  0xFFF240BF - 0xFFF24104 (size=69 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF16573 (sub_FFF16573) [Code_Near_Call]
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF240BF:
  ; XREF IN: 0xFFF24155(Data_Offset)
  FFF240BF  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF240C5  59F597            movu.b  97h[r15], r5
  FFF240C8  FB22FBAA0000      mov.l   #byte_AAFB, r2  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF240CE  63E5              mul     #0Eh, r5
  FFF240D0  4825              add     [r2], r5
  FFF240D2  FB42E9ACF9FF      mov.l   #unk_FFF9ACE9, r4  ; XREF OUT: 0xFFF9ACE9:unk_FFF9ACE9
  FFF240D8  FEC543            movu.b  [r5, r4], r3
  FFF240DB  C7F3A7            mov.b   r3, 0A7h[r15]
  FFF240DE  059524FF          bsr.a   sub_FFF16573  ; XREF OUT: 0xFFF16573:sub_FFF16573
  FFF240E2  6101              cmp     #0, r1
  FFF240E4  211D              bne.b   loc_FFF24101  ; XREF OUT: 0xFFF24101:loc_FFF24101
  FFF240E6  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF240EC  59F598            movu.b  98h[r15], r5
  FFF240EF  6611              mov.l   #1, r1
  FFF240F1  6155              cmp     #5, r5
  FFF240F3  1E                bne.s   loc_FFF240F9  ; XREF OUT: 0xFFF240F9:loc_FFF240F9
  FFF240F4  05BA04FF          bsr.a   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
  FFF240F8  0D                bra.s   loc_FFF240FD  ; XREF OUT: 0xFFF240FD:loc_FFF240FD
loc_FFF240F9:
  ; XREF IN: 0xFFF240F3(Code_Near_Jump)
  FFF240F9  058E04FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
loc_FFF240FD:
  ; XREF IN: 0xFFF240F8(Code_Near_Jump)
  FFF240FD  050B9D02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF24101:
  ; XREF IN: 0xFFF240E4(Code_Near_Jump)
  FFF24101  6601              mov.l   #0, r1
  FFF24103  02                rts
