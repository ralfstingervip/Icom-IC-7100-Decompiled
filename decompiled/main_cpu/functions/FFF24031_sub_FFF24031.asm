; ============================================================================
; Function: sub_FFF24031
; Address:  0xFFF24031 - 0xFFF2405D (size=44 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF161C6 (sub_FFF161C6) [Code_Near_Call]
; ============================================================================

sub_FFF24031:
  ; XREF IN: 0xFFF7F99C(Data_Offset)
  FFF24031  7EA6              push.l  r6
  FFF24033  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF24039  F456              btst    #6, [r5].b
  FFF2403B  FCDB22            scgeu.l r2
  FFF2403E  6601              mov.l   #0, r1
  FFF24040  058621FF          bsr.a   sub_FFF161C6  ; XREF OUT: 0xFFF161C6:sub_FFF161C6
  FFF24044  6626              mov.l   #2, r6
  FFF24046  6101              cmp     #0, r1
  FFF24048  13                beq.s   loc_FFF2404B  ; XREF OUT: 0xFFF2404B:loc_FFF2404B
  FFF24049  6616              mov.l   #1, r6
loc_FFF2404B:
  ; XREF IN: 0xFFF24048(Code_Near_Jump)
  FFF2404B  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF24051  EF61              mov.l   r6, r1
  FFF24053  F456              btst    #6, [r5].b
  FFF24055  13                beq.s   loc_FFF24058  ; XREF OUT: 0xFFF24058:loc_FFF24058
  FFF24056  6601              mov.l   #0, r1
loc_FFF24058:
  ; XREF IN: 0xFFF24055(Code_Near_Jump)
  FFF24058  5B11              movu.b  r1, r1
  FFF2405A  3F6601            rtsd    #4, r6-r6
