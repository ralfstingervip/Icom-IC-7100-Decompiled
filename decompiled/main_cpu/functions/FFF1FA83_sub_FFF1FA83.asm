; ============================================================================
; Function: sub_FFF1FA83
; Address:  0xFFF1FA83 - 0xFFF1FA91 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF1FA83:
  ; XREF IN: 0xFFF7F73C(Data_Offset)
  FFF1FA83  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FA89  6621              mov.l   #2, r1
  FFF1FA8B  F456              btst    #6, [r5].b
  FFF1FA8D  13                beq.s   loc_FFF1FA90  ; XREF OUT: 0xFFF1FA90:loc_FFF1FA90
  FFF1FA8E  6601              mov.l   #0, r1
loc_FFF1FA90:
  ; XREF IN: 0xFFF1FA8D(Code_Near_Jump)
  FFF1FA90  02                rts
