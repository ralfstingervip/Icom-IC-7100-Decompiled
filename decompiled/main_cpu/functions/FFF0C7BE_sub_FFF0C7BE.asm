; ============================================================================
; Function: sub_FFF0C7BE
; Address:  0xFFF0C7BE - 0xFFF0C7EB (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C8D6 (sub_FFF0C852) [Code_Near_Call]
; ============================================================================

sub_FFF0C7BE:
  ; XREF IN: 0xFFF0C8D6(Code_Near_Call)
  FFF0C7BE  FB32CC8A0000      mov.l   #byte_8ACC, r3  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C7C4  B134              movu.b  4[r3], r4
  FFF0C7C6  6601              mov.l   #0, r1
  FFF0C7C8  6C84              shll    #8, r4
  FFF0C7CA  493405            add     5[r3], r4
  FFF0C7CD  5F44              movu.w  r4, r4
  FFF0C7CF  76049333          cmp     #3393h, r4
  FFF0C7D3  16                beq.s   loc_FFF0C7D9  ; XREF OUT: 0xFFF0C7D9:loc_FFF0C7D9
  FFF0C7D4  6104              cmp     #0, r4
  FFF0C7D6  13                beq.s   loc_FFF0C7D9  ; XREF OUT: 0xFFF0C7D9:loc_FFF0C7D9
  FFF0C7D7  6611              mov.l   #1, r1
loc_FFF0C7D9:
  ; XREF IN: 0xFFF0C7D3(Code_Near_Jump), 0xFFF0C7D6(Code_Near_Jump)
  FFF0C7D9  B1B4              movu.b  6[r3], r4
  FFF0C7DB  6C84              shll    #8, r4
  FFF0C7DD  493407            add     7[r3], r4
  FFF0C7E0  5F44              movu.w  r4, r4
  FFF0C7E2  6114              cmp     #1, r4
  FFF0C7E4  16                beq.s   loc_FFF0C7EA  ; XREF OUT: 0xFFF0C7EA:loc_FFF0C7EA
  FFF0C7E5  6104              cmp     #0, r4
  FFF0C7E7  13                beq.s   loc_FFF0C7EA  ; XREF OUT: 0xFFF0C7EA:loc_FFF0C7EA
  FFF0C7E8  6611              mov.l   #1, r1
loc_FFF0C7EA:
  ; XREF IN: 0xFFF0C7E4(Code_Near_Jump), 0xFFF0C7E7(Code_Near_Jump)
  FFF0C7EA  02                rts
