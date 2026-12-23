; ============================================================================
; Function: sub_FFF242F0
; Address:  0xFFF242F0 - 0xFFF24310 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2428F (sub_FFF2428F) [Code_Near_Call]
; ============================================================================

sub_FFF242F0:
  ; XREF IN: 0xFFF7FA04(Data_Offset)
  FFF242F0  7EA6              push.l  r6
  FFF242F2  6611              mov.l   #1, r1
  FFF242F4  399BFF            bsr.w   sub_FFF2428F  ; XREF OUT: 0xFFF2428F:sub_FFF2428F
  FFF242F7  6626              mov.l   #2, r6
  FFF242F9  6101              cmp     #0, r1
  FFF242FB  13                beq.s   loc_FFF242FE  ; XREF OUT: 0xFFF242FE:loc_FFF242FE
  FFF242FC  6616              mov.l   #1, r6
loc_FFF242FE:
  ; XREF IN: 0xFFF242FB(Code_Near_Jump)
  FFF242FE  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF24304  EF61              mov.l   r6, r1
  FFF24306  F456              btst    #6, [r5].b
  FFF24308  13                beq.s   loc_FFF2430B  ; XREF OUT: 0xFFF2430B:loc_FFF2430B
  FFF24309  6601              mov.l   #0, r1
loc_FFF2430B:
  ; XREF IN: 0xFFF24308(Code_Near_Jump)
  FFF2430B  5B11              movu.b  r1, r1
  FFF2430D  3F6601            rtsd    #4, r6-r6
