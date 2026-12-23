; ============================================================================
; Function: sub_FFF1FFF1
; Address:  0xFFF1FFF1 - 0xFFF20017 (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4B361 (sub_FFF4B361) [Code_Near_Call]
; ============================================================================

sub_FFF1FFF1:
  ; XREF IN: 0xFFF7F81C(Data_Offset)
  FFF1FFF1  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FFF7  F456              btst    #6, [r5].b
  FFF1FFF9  FCDB22            scgeu.l r2
  FFF1FFFC  6601              mov.l   #0, r1
  FFF1FFFE  0563B302          bsr.a   sub_FFF4B361  ; XREF OUT: 0xFFF4B361:sub_FFF4B361
  FFF20002  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF20008  F456              btst    #6, [r5].b
  FFF2000A  1A                bne.s   loc_FFF20014  ; XREF OUT: 0xFFF20014:loc_FFF20014
  FFF2000B  6101              cmp     #0, r1
  FFF2000D  14                beq.s   loc_FFF20011  ; XREF OUT: 0xFFF20011:loc_FFF20011
  FFF2000E  6611              mov.l   #1, r1
  FFF20010  02                rts
loc_FFF20011:
  ; XREF IN: 0xFFF2000D(Code_Near_Jump)
  FFF20011  6621              mov.l   #2, r1
  FFF20013  02                rts
loc_FFF20014:
  ; XREF IN: 0xFFF2000A(Code_Near_Jump)
  FFF20014  6601              mov.l   #0, r1
  FFF20016  02                rts
