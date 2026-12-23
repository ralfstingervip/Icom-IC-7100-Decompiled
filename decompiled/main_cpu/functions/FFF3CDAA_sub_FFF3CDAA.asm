; ============================================================================
; Function: sub_FFF3CDAA
; Address:  0xFFF3CDAA - 0xFFF3CDD6 (size=44 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3CFD6 (sub_FFF3CFD6) [Code_Near_Call]
;   -> 0xFFF3CFAF (sub_FFF3CFAF) [Code_Near_Call]
;   -> 0xFFF3CF8C (sub_FFF3CF8C) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF3CDAA:
  ; XREF IN: 0xFFF7F634(Data_Offset)
  FFF3CDAA  6611              mov.l   #1, r1
  FFF3CDAC  0B                bra.s   loc_FFF3CDAF  ; XREF OUT: 0xFFF3CDAF:loc_FFF3CDAF
loc_FFF3CDAD:
  ; XREF IN: 0xFFF7F62C(Data_Offset)
  FFF3CDAD  6601              mov.l   #0, r1
loc_FFF3CDAF:
  ; XREF IN: 0xFFF3CDAC(Code_Near_Jump)
  FFF3CDAF  5B11              movu.b  r1, r1
  FFF3CDB1  392502            bsr.w   sub_FFF3CFD6  ; XREF OUT: 0xFFF3CFD6:sub_FFF3CFD6
  FFF3CDB4  6101              cmp     #0, r1
  FFF3CDB6  2014              beq.b   loc_FFF3CDCA  ; XREF OUT: 0xFFF3CDCA:loc_FFF3CDCA
  FFF3CDB8  39F701            bsr.w   sub_FFF3CFAF  ; XREF OUT: 0xFFF3CFAF:sub_FFF3CFAF
  FFF3CDBB  39D101            bsr.w   sub_FFF3CF8C  ; XREF OUT: 0xFFF3CF8C:sub_FFF3CF8C
  FFF3CDBE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CDC4  F054              bset    #4, [r5].b
  FFF3CDC6  051F26FD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF3CDCA:
  ; XREF IN: 0xFFF3CDB6(Code_Near_Jump)
  FFF3CDCA  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF3CDD0  F454              btst    #4, [r5].b
  FFF3CDD2  FCDB10            sceq.l  r1
  FFF3CDD5  02                rts
