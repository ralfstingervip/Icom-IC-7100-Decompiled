; ============================================================================
; Function: sub_FFF5A9C0
; Address:  0xFFF5A9C0 - 0xFFF5AA23 (size=99 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5AC4D (sub_FFF5ABCC) [Code_Near_Jump]
; ============================================================================

sub_FFF5A9C0:
  ; XREF IN: 0xFFF5AC4D(Code_Near_Jump)
  FFF5A9C0  6E67              pushm   r6-r7
  FFF5A9C2  5B33              movu.b  r3, r3
  FFF5A9C4  EF17              mov.l   r1, r7
  FFF5A9C6  EF24              mov.l   r2, r4
  FFF5A9C8  754114            mov.l   #14h, r1
  FFF5A9CB  FB22F6FB0000      mov.l   #byte_FBF6, r2  ; XREF OUT: 0x0000FBF6:byte_FBF6
  FFF5A9D1  FB6248D00000      mov.l   #byte_D048, r6  ; XREF OUT: 0x0000D048:byte_D048
  FFF5A9D7  6103              cmp     #0, r3
  FFF5A9D9  2110              bne.b   loc_FFF5A9E9  ; XREF OUT: 0xFFF5A9E9:loc_FFF5A9E9
  FFF5A9DB  66A1              mov.l   #0Ah, r1
  FFF5A9DD  FB22A3FB0000      mov.l   #byte_FBA3, r2  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5A9E3  FB623ED00000      mov.l   #byte_D03E, r6  ; XREF OUT: 0x0000D03E:byte_D03E
loc_FFF5A9E9:
  ; XREF IN: 0xFFF5A9D9(Code_Near_Jump)
  FFF5A9E9  5B44              movu.b  r4, r4
  FFF5A9EB  EF43              mov.l   r4, r3
  FFF5A9ED  7554FF            cmp     #-1, r4
  FFF5A9F0  2111              bne.b   loc_FFF5AA01  ; XREF OUT: 0xFFF5AA01:loc_FFF5AA01
  FFF5A9F2  5824              movu.b  [r2], r4
  FFF5A9F4  7113FF            add     #-1, r1, r3
  FFF5A9F7  4714              cmp     r1, r4
  FFF5A9F9  2808              bge.b   loc_FFF5AA01  ; XREF OUT: 0xFFF5AA01:loc_FFF5AA01
  FFF5A9FB  EF43              mov.l   r4, r3
  FFF5A9FD  6214              add     #1, r4
  FFF5A9FF  C324              mov.b   r4, [r2]
loc_FFF5AA01:
  ; XREF IN: 0xFFF5A9F0(Code_Near_Jump), 0xFFF5A9F9(Code_Near_Jump)
  FFF5AA01  716401            add     #1, r6, r4
  FFF5AA04  5B33              movu.b  r3, r3
  FFF5AA06  4764              cmp     r6, r4
  FFF5AA08  2A0A              bgt.b   loc_FFF5AA12  ; XREF OUT: 0xFFF5AA12:loc_FFF5AA12
  FFF5AA0A  EF41              mov.l   r4, r1
  FFF5AA0C  EF62              mov.l   r6, r2
  FFF5AA0E  7F8F              smovf
  FFF5AA10  2E0E              bra.b   loc_FFF5AA1E  ; XREF OUT: 0xFFF5AA1E:loc_FFF5AA1E
loc_FFF5AA12:
  ; XREF IN: 0xFFF5AA08(Code_Near_Jump)
  FFF5AA12  FF2143            add     r4, r3, r1
  FFF5AA15  FF2263            add     r6, r3, r2
  FFF5AA18  6011              sub     #1, r1
  FFF5AA1A  6012              sub     #1, r2
  FFF5AA1C  7F8B              smovb
loc_FFF5AA1E:
  ; XREF IN: 0xFFF5AA10(Code_Near_Jump)
  FFF5AA1E  C367              mov.b   r7, [r6]
  FFF5AA20  3F6702            rtsd    #8, r6-r7
