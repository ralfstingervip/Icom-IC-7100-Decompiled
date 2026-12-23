; ============================================================================
; Function: sub_FFF1F1C9
; Address:  0xFFF1F1C9 - 0xFFF1F1E2 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF24565 (sub_FFF24565) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F1C9:
  ; XREF IN: 0xFFF1F192(Data_Offset)
  FFF1F1C9  7EA6              push.l  r6
  FFF1F1CB  399A53            bsr.w   sub_FFF24565  ; XREF OUT: 0xFFF24565:sub_FFF24565
  FFF1F1CE  6646              mov.l   #4, r6
  FFF1F1D0  6101              cmp     #0, r1
  FFF1F1D2  14                beq.s   loc_FFF1F1D6  ; XREF OUT: 0xFFF1F1D6:loc_FFF1F1D6
  FFF1F1D3  6626              mov.l   #2, r6
  FFF1F1D5  08                bra.s   loc_FFF1F1DD  ; XREF OUT: 0xFFF1F1DD:loc_FFF1F1DD
loc_FFF1F1D6:
  ; XREF IN: 0xFFF1F1D2(Code_Near_Jump)
  FFF1F1D6  75411B            mov.l   #1Bh, r1
  FFF1F1D9  0514CF01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1F1DD:
  ; XREF IN: 0xFFF1F1D5(Code_Near_Jump)
  FFF1F1DD  EF61              mov.l   r6, r1
  FFF1F1DF  3F6601            rtsd    #4, r6-r6
