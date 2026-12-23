; ============================================================================
; Function: sub_FFF2860D
; Address:  0xFFF2860D - 0xFFF2864D (size=64 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF29B93 (sub_FFF29B93) [Code_Near_Call]
; ============================================================================

sub_FFF2860D:
  FFF2860D  05861500          bsr.a   sub_FFF29B93  ; XREF OUT: 0xFFF29B93:sub_FFF29B93
  FFF28611  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF28617  7C01              btst    #0, r1
  FFF28619  FCFD5209          bmgeu   #7, 9[r5].b
  FFF2861D  7C01              btst    #0, r1
  FFF2861F  FCF95209          bmgeu   #6, 9[r5].b
  FFF28623  6615              mov.l   #1, r5
  FFF28625  6101              cmp     #0, r1
  FFF28627  13                beq.s   loc_FFF2862A  ; XREF OUT: 0xFFF2862A:loc_FFF2862A
  FFF28628  6625              mov.l   #2, r5
loc_FFF2862A:
  ; XREF IN: 0xFFF28627(Code_Near_Jump)
  FFF2862A  87ED              mov.b   r5, 1Fh[r6]
  FFF2862C  6615              mov.l   #1, r5
  FFF2862E  6101              cmp     #0, r1
  FFF28630  13                beq.s   loc_FFF28633  ; XREF OUT: 0xFFF28633:loc_FFF28633
  FFF28631  6605              mov.l   #0, r5
loc_FFF28633:
  ; XREF IN: 0xFFF28630(Code_Near_Jump)
  FFF28633  C76562            mov.b   r5, 62h[r6]
  FFF28636  EF15              mov.l   r1, r5
  FFF28638  FB22AABDF9FF      mov.l   #unk_FFF9BDAA, r2  ; XREF OUT: 0xFFF9BDAA:unk_FFF9BDAA
  FFF2863E  751542            mul     #42h, r5 ; 'B'
  FFF28641  EF71              mov.l   r7, r1
  FFF28643  4B52              add     r5, r2
  FFF28645  754342            mov.l   #42h, r3 ; 'B'
  FFF28648  7F8F              smovf
  FFF2864A  3F6702            rtsd    #8, r6-r7
