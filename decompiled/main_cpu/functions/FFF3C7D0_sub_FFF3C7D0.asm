; ============================================================================
; Function: sub_FFF3C7D0
; Address:  0xFFF3C7D0 - 0xFFF3C7F9 (size=41 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4B324 (sub_FFF4B324) [Code_Near_Call]
;   -> 0xFFF565B0 (sub_FFF565B0) [Code_Near_Call]
; ============================================================================

sub_FFF3C7D0:
  ; XREF IN: 0xFFF86BB4(Data_Offset)
  FFF3C7D0  6E67              pushm   r6-r7
  FFF3C7D2  EF17              mov.l   r1, r7
  FFF3C7D4  0550EB00          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF3C7D8  6606              mov.l   #0, r6
  FFF3C7DA  6111              cmp     #1, r1
  FFF3C7DC  1E                bne.s   loc_FFF3C7E2  ; XREF OUT: 0xFFF3C7E2:loc_FFF3C7E2
  FFF3C7DD  F87400            mov.b   #0, [r7]
  FFF3C7E0  2E0E              bra.b   loc_FFF3C7EE  ; XREF OUT: 0xFFF3C7EE:loc_FFF3C7EE
loc_FFF3C7E2:
  ; XREF IN: 0xFFF3C7DC(Code_Near_Jump)
  FFF3C7E2  6621              mov.l   #2, r1
  FFF3C7E4  05CC9D01          bsr.a   sub_FFF565B0  ; XREF OUT: 0xFFF565B0:sub_FFF565B0
  FFF3C7E8  6101              cmp     #0, r1
  FFF3C7EA  17                beq.s   loc_FFF3C7F1  ; XREF OUT: 0xFFF3C7F1:loc_FFF3C7F1
  FFF3C7EB  F87402            mov.b   #2, [r7]
loc_FFF3C7EE:
  ; XREF IN: 0xFFF3C7E0(Code_Near_Jump)
  FFF3C7EE  6616              mov.l   #1, r6
  FFF3C7F0  0C                bra.s   loc_FFF3C7F4  ; XREF OUT: 0xFFF3C7F4:loc_FFF3C7F4
loc_FFF3C7F1:
  ; XREF IN: 0xFFF3C7EA(Code_Near_Jump)
  FFF3C7F1  F87401            mov.b   #1, [r7]
loc_FFF3C7F4:
  ; XREF IN: 0xFFF3C7F0(Code_Near_Jump)
  FFF3C7F4  EF61              mov.l   r6, r1
  FFF3C7F6  3F6702            rtsd    #8, r6-r7
