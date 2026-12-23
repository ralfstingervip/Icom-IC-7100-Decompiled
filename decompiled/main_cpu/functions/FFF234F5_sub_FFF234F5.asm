; ============================================================================
; Function: sub_FFF234F5
; Address:  0xFFF234F5 - 0xFFF2351D (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF17B95 (sub_FFF17B95) [Code_Near_Call]
; ============================================================================

sub_FFF234F5:
  ; XREF IN: 0xFFF234BD(Data_Offset)
  FFF234F5  6602              mov.l   #0, r2
  FFF234F7  EF21              mov.l   r2, r1
  FFF234F9  0D                bra.s   loc_FFF234FE  ; XREF OUT: 0xFFF234FE:loc_FFF234FE
loc_FFF234FA:
  ; XREF IN: 0xFFF234C3(Data_Offset)
  FFF234FA  6642              mov.l   #4, r2
  FFF234FC  6611              mov.l   #1, r1
loc_FFF234FE:
  ; XREF IN: 0xFFF234F9(Code_Near_Jump)
  FFF234FE  7EA6              push.l  r6
  FFF23500  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF23506  7C01              btst    #0, r1
  FFF23508  FCF452            bmgeu   #5, [r5].b
  FFF2350B  6601              mov.l   #0, r1
  FFF2350D  EF26              mov.l   r2, r6
  FFF2350F  058646FF          bsr.a   sub_FFF17B95  ; XREF OUT: 0xFFF17B95:sub_FFF17B95
  FFF23513  6101              cmp     #0, r1
  FFF23515  1B                bne.s   loc_FFF23518  ; XREF OUT: 0xFFF23518:loc_FFF23518
  FFF23516  6626              mov.l   #2, r6
loc_FFF23518:
  ; XREF IN: 0xFFF23515(Code_Near_Jump)
  FFF23518  5B61              movu.b  r6, r1
  FFF2351A  3F6601            rtsd    #4, r6-r6
