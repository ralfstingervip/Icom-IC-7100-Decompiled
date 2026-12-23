; ============================================================================
; Function: sub_FFF3475A
; Address:  0xFFF3475A - 0xFFF3478B (size=49 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF56705 (sub_FFF56705) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EA7D: '        '
; ============================================================================

sub_FFF3475A:
  ; XREF IN: 0xFFF7FD00(Data_Offset)
  FFF3475A  7EA6              push.l  r6
  FFF3475C  6080              sub     #8, sp
  FFF3475E  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34764  5852              movu.b  [r5], r2
  FFF34766  EF16              mov.l   r1, r6
  FFF34768  EF01              mov.l   sp, r1
  FFF3476A  059B1F02          bsr.a   sub_FFF56705  ; XREF OUT: 0xFFF56705:sub_FFF56705
  FFF3476E  FB227DEAF9FF      mov.l   #asc_FFF9EA7D, r2; "        "  ; XREF OUT: 0xFFF9EA7D:asc_FFF9EA7D
  FFF34774  EF01              mov.l   sp, r1
  FFF34776  6683              mov.l   #8, r3
  FFF34778  05836E04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF3477C  6101              cmp     #0, r1
  FFF3477E  15                beq.s   loc_FFF34783  ; XREF OUT: 0xFFF34783:loc_FFF34783
  FFF3477F  F86403            mov.b   #3, [r6]
  FFF34782  0C                bra.s   loc_FFF34786  ; XREF OUT: 0xFFF34786:loc_FFF34786
loc_FFF34783:
  ; XREF IN: 0xFFF3477E(Code_Near_Jump)
  FFF34783  F86402            mov.b   #2, [r6]
loc_FFF34786:
  ; XREF IN: 0xFFF34782(Code_Near_Jump)
  FFF34786  6601              mov.l   #0, r1
  FFF34788  3F6603            rtsd    #0Ch, r6-r6
