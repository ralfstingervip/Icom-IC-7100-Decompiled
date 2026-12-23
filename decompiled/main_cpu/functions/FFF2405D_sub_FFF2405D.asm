; ============================================================================
; Function: sub_FFF2405D
; Address:  0xFFF2405D - 0xFFF24089 (size=44 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF161C6 (sub_FFF161C6) [Code_Near_Call]
; ============================================================================

sub_FFF2405D:
  ; XREF IN: 0xFFF7F9A4(Data_Offset)
  FFF2405D  7EA6              push.l  r6
  FFF2405F  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF24065  F456              btst    #6, [r5].b
  FFF24067  FCDB22            scgeu.l r2
  FFF2406A  6611              mov.l   #1, r1
  FFF2406C  055A21FF          bsr.a   sub_FFF161C6  ; XREF OUT: 0xFFF161C6:sub_FFF161C6
  FFF24070  6626              mov.l   #2, r6
  FFF24072  6101              cmp     #0, r1
  FFF24074  13                beq.s   loc_FFF24077  ; XREF OUT: 0xFFF24077:loc_FFF24077
  FFF24075  6616              mov.l   #1, r6
loc_FFF24077:
  ; XREF IN: 0xFFF24074(Code_Near_Jump)
  FFF24077  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF2407D  EF61              mov.l   r6, r1
  FFF2407F  F456              btst    #6, [r5].b
  FFF24081  13                beq.s   loc_FFF24084  ; XREF OUT: 0xFFF24084:loc_FFF24084
  FFF24082  6601              mov.l   #0, r1
loc_FFF24084:
  ; XREF IN: 0xFFF24081(Code_Near_Jump)
  FFF24084  5B11              movu.b  r1, r1
  FFF24086  3F6601            rtsd    #4, r6-r6
