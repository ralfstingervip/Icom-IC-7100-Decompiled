; ============================================================================
; Function: sub_FFF36C36
; Address:  0xFFF36C36 - 0xFFF36C71 (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36C0E (sub_FFF36BFD) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF36CD9 (sub_FFF36CD9) [Code_Near_Call]
;   -> 0xFFF06EBE (sub_FFF06EBE) [Code_Near_Call]
;   -> 0xFFF36D8F (sub_FFF36D8F) [Code_Near_Call]
;   -> 0xFFF36C71 (sub_FFF36C71) [Code_Near_Call]
; ============================================================================

sub_FFF36C36:
  ; XREF IN: 0xFFF36C0E(Code_Near_Call)
  FFF36C36  7EA6              push.l  r6
  FFF36C38  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36C3E  6606              mov.l   #0, r6
  FFF36C40  F457              btst    #7, [r5].b
  FFF36C42  16                beq.s   loc_FFF36C48  ; XREF OUT: 0xFFF36C48:loc_FFF36C48
  FFF36C43  39CD00            bsr.w   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF36C46  2E26              bra.b   loc_FFF36C6C  ; XREF OUT: 0xFFF36C6C:loc_FFF36C6C
loc_FFF36C48:
  ; XREF IN: 0xFFF36C42(Code_Near_Jump)
  FFF36C48  399100            bsr.w   sub_FFF36CD9  ; XREF OUT: 0xFFF36CD9:sub_FFF36CD9
  FFF36C4B  6101              cmp     #0, r1
  FFF36C4D  201D              beq.b   loc_FFF36C6A  ; XREF OUT: 0xFFF36C6A:loc_FFF36C6A
  FFF36C4F  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36C55  F057              bset    #7, [r5].b
  FFF36C57  6611              mov.l   #1, r1
  FFF36C59  056502FD          bsr.a   sub_FFF06EBE  ; XREF OUT: 0xFFF06EBE:sub_FFF06EBE
  FFF36C5D  393201            bsr.w   sub_FFF36D8F  ; XREF OUT: 0xFFF36D8F:sub_FFF36D8F
  FFF36C60  6601              mov.l   #0, r1
  FFF36C62  055C02FD          bsr.a   sub_FFF06EBE  ; XREF OUT: 0xFFF06EBE:sub_FFF06EBE
  FFF36C66  390B00            bsr.w   sub_FFF36C71  ; XREF OUT: 0xFFF36C71:sub_FFF36C71
  FFF36C69  0B                bra.s   loc_FFF36C6C  ; XREF OUT: 0xFFF36C6C:loc_FFF36C6C
loc_FFF36C6A:
  ; XREF IN: 0xFFF36C4D(Code_Near_Jump)
  FFF36C6A  6616              mov.l   #1, r6
loc_FFF36C6C:
  ; XREF IN: 0xFFF36C46(Code_Near_Jump), 0xFFF36C69(Code_Near_Jump)
  FFF36C6C  EF61              mov.l   r6, r1
  FFF36C6E  3F6601            rtsd    #4, r6-r6
