; ============================================================================
; Function: sub_FFF2864D
; Address:  0xFFF2864D - 0xFFF2868D (size=64 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF29B93 (sub_FFF29B93) [Code_Near_Call]
; ============================================================================

sub_FFF2864D:
  FFF2864D  05461500          bsr.a   sub_FFF29B93  ; XREF OUT: 0xFFF29B93:sub_FFF29B93
  FFF28651  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF28657  7C01              btst    #0, r1
  FFF28659  FCFD5209          bmgeu   #7, 9[r5].b
  FFF2865D  7C01              btst    #0, r1
  FFF2865F  FCF95209          bmgeu   #6, 9[r5].b
  FFF28663  6615              mov.l   #1, r5
  FFF28665  6101              cmp     #0, r1
  FFF28667  13                beq.s   loc_FFF2866A  ; XREF OUT: 0xFFF2866A:loc_FFF2866A
  FFF28668  6625              mov.l   #2, r5
loc_FFF2866A:
  ; XREF IN: 0xFFF28667(Code_Near_Jump)
  FFF2866A  87ED              mov.b   r5, 1Fh[r6]
  FFF2866C  6615              mov.l   #1, r5
  FFF2866E  6101              cmp     #0, r1
  FFF28670  13                beq.s   loc_FFF28673  ; XREF OUT: 0xFFF28673:loc_FFF28673
  FFF28671  6605              mov.l   #0, r5
loc_FFF28673:
  ; XREF IN: 0xFFF28670(Code_Near_Jump)
  FFF28673  C76562            mov.b   r5, 62h[r6]
  FFF28676  EF15              mov.l   r1, r5
  FFF28678  FB222EBEF9FF      mov.l   #unk_FFF9BE2E, r2  ; XREF OUT: 0xFFF9BE2E:unk_FFF9BE2E
  FFF2867E  751542            mul     #42h, r5 ; 'B'
  FFF28681  EF71              mov.l   r7, r1
  FFF28683  4B52              add     r5, r2
  FFF28685  754342            mov.l   #42h, r3 ; 'B'
  FFF28688  7F8F              smovf
  FFF2868A  3F6702            rtsd    #8, r6-r7
