; ============================================================================
; Function: sub_FFF3C8B7
; Address:  0xFFF3C8B7 - 0xFFF3C8E0 (size=41 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4B324 (sub_FFF4B324) [Code_Near_Call]
;   -> 0xFFF565B0 (sub_FFF565B0) [Code_Near_Call]
; ============================================================================

sub_FFF3C8B7:
  ; XREF IN: 0xFFF86D4C(Data_Offset)
  FFF3C8B7  6E67              pushm   r6-r7
  FFF3C8B9  EF17              mov.l   r1, r7
  FFF3C8BB  0569EA00          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF3C8BF  6606              mov.l   #0, r6
  FFF3C8C1  6111              cmp     #1, r1
  FFF3C8C3  1E                bne.s   loc_FFF3C8C9  ; XREF OUT: 0xFFF3C8C9:loc_FFF3C8C9
  FFF3C8C4  F87400            mov.b   #0, [r7]
  FFF3C8C7  2E0E              bra.b   loc_FFF3C8D5  ; XREF OUT: 0xFFF3C8D5:loc_FFF3C8D5
loc_FFF3C8C9:
  ; XREF IN: 0xFFF3C8C3(Code_Near_Jump)
  FFF3C8C9  6611              mov.l   #1, r1
  FFF3C8CB  05E59C01          bsr.a   sub_FFF565B0  ; XREF OUT: 0xFFF565B0:sub_FFF565B0
  FFF3C8CF  6101              cmp     #0, r1
  FFF3C8D1  17                beq.s   loc_FFF3C8D8  ; XREF OUT: 0xFFF3C8D8:loc_FFF3C8D8
  FFF3C8D2  F87402            mov.b   #2, [r7]
loc_FFF3C8D5:
  ; XREF IN: 0xFFF3C8C7(Code_Near_Jump)
  FFF3C8D5  6616              mov.l   #1, r6
  FFF3C8D7  0C                bra.s   loc_FFF3C8DB  ; XREF OUT: 0xFFF3C8DB:loc_FFF3C8DB
loc_FFF3C8D8:
  ; XREF IN: 0xFFF3C8D1(Code_Near_Jump)
  FFF3C8D8  F87401            mov.b   #1, [r7]
loc_FFF3C8DB:
  ; XREF IN: 0xFFF3C8D7(Code_Near_Jump)
  FFF3C8DB  EF61              mov.l   r6, r1
  FFF3C8DD  3F6702            rtsd    #8, r6-r7
