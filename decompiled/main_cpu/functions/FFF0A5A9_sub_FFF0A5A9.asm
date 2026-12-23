; ============================================================================
; Function: sub_FFF0A5A9
; Address:  0xFFF0A5A9 - 0xFFF0A5E1 (size=56 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF212F5 (sub_FFF212F5) [Code_Near_Call]
;   -> 0xFFF21631 (sub_FFF21631) [Code_Near_Call]
; ============================================================================

sub_FFF0A5A9:
  ; XREF IN: 0xFFF7DD44(Data_Offset)
  FFF0A5A9  6E67              pushm   r6-r7
  FFF0A5AB  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A5B1  B0DF              movu.b  3[r5], r7
  FFF0A5B3  6626              mov.l   #2, r6
  FFF0A5B5  6117              cmp     #1, r7
  FFF0A5B7  2A25              bgt.b   loc_FFF0A5DC  ; XREF OUT: 0xFFF0A5DC:loc_FFF0A5DC
  FFF0A5B9  05F18F03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A5BD  6101              cmp     #0, r1
  FFF0A5BF  211D              bne.b   loc_FFF0A5DC  ; XREF OUT: 0xFFF0A5DC:loc_FFF0A5DC
  FFF0A5C1  059D7001          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF0A5C5  4771              cmp     r7, r1
  FFF0A5C7  200D              beq.b   loc_FFF0A5D4  ; XREF OUT: 0xFFF0A5D4:loc_FFF0A5D4
  FFF0A5C9  05BBB2FF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF0A5CD  6107              cmp     #0, r7
  FFF0A5CF  1D                bne.s   loc_FFF0A5D4  ; XREF OUT: 0xFFF0A5D4:loc_FFF0A5D4
  FFF0A5D0  05256D01          bsr.a   sub_FFF212F5  ; XREF OUT: 0xFFF212F5:sub_FFF212F5
loc_FFF0A5D4:
  ; XREF IN: 0xFFF0A5C7(Code_Near_Jump), 0xFFF0A5CF(Code_Near_Jump)
  FFF0A5D4  EF71              mov.l   r7, r1
  FFF0A5D6  055B7001          bsr.a   sub_FFF21631  ; XREF OUT: 0xFFF21631:sub_FFF21631
  FFF0A5DA  6606              mov.l   #0, r6
loc_FFF0A5DC:
  ; XREF IN: 0xFFF0A5B7(Code_Near_Jump), 0xFFF0A5BF(Code_Near_Jump)
  FFF0A5DC  EF61              mov.l   r6, r1
  FFF0A5DE  3F6702            rtsd    #8, r6-r7
