; ============================================================================
; Function: sub_FFF2006D
; Address:  0xFFF2006D - 0xFFF20093 (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4B3A5 (sub_FFF4B3A5) [Code_Near_Call]
; ============================================================================

sub_FFF2006D:
  ; XREF IN: 0xFFF7F82C(Data_Offset)
  FFF2006D  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF20073  F456              btst    #6, [r5].b
  FFF20075  FCDB22            scgeu.l r2
  FFF20078  6611              mov.l   #1, r1
  FFF2007A  052BB302          bsr.a   sub_FFF4B3A5  ; XREF OUT: 0xFFF4B3A5:sub_FFF4B3A5
  FFF2007E  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF20084  F456              btst    #6, [r5].b
  FFF20086  1A                bne.s   loc_FFF20090  ; XREF OUT: 0xFFF20090:loc_FFF20090
  FFF20087  6101              cmp     #0, r1
  FFF20089  14                beq.s   loc_FFF2008D  ; XREF OUT: 0xFFF2008D:loc_FFF2008D
  FFF2008A  6611              mov.l   #1, r1
  FFF2008C  02                rts
loc_FFF2008D:
  ; XREF IN: 0xFFF20089(Code_Near_Jump)
  FFF2008D  6621              mov.l   #2, r1
  FFF2008F  02                rts
loc_FFF20090:
  ; XREF IN: 0xFFF20086(Code_Near_Jump)
  FFF20090  6601              mov.l   #0, r1
  FFF20092  02                rts
