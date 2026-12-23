; ============================================================================
; Function: sub_FFF65780
; Address:  0xFFF65780 - 0xFFF6581B (size=155 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF69BB6 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A449 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A4F9 (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF65780:
  ; XREF IN: 0xFFF69BB6(Code_Near_Call), 0xFFF6A449(Code_Near_Call), 0xFFF6A4F9(Code_Near_Call)
  FFF65780  6E6A              pushm   r6-r10
  FFF65782  EF16              mov.l   r1, r6
  FFF65784  EF28              mov.l   r2, r8
  FFF65786  EF39              mov.l   r3, r9
  FFF65788  FB122C1A0100      mov.l   #byte_11A2C, r1  ; XREF OUT: 0x00011A2C:byte_11A2C
  FFF6578E  EF62              mov.l   r6, r2
  FFF65790  FB36FF            mov.l   #-1, r3
  FFF65793  EF47              mov.l   r4, r7
  FFF65795  590A18            movu.b  arg_0[sp], r10
  FFF65798  7F87              smovu
  FFF6579A  FB12681A0100      mov.l   #byte_11A68, r1  ; XREF OUT: 0x00011A68:byte_11A68
  FFF657A0  EF62              mov.l   r6, r2
  FFF657A2  FB36FF            mov.l   #-1, r3
  FFF657A5  7F87              smovu
  FFF657A7  FB42441A0000      mov.l   #byte_1A44, r4  ; XREF OUT: 0x00001A44:byte_1A44
  FFF657AD  E348              mov.l   r8, [r4]
  FFF657AF  FB42B81A0100      mov.l   #byte_11AB8, r4  ; XREF OUT: 0x00011AB8:byte_11AB8
  FFF657B5  C349              mov.b   r9, [r4]
  FFF657B7  FB42B91A0100      mov.l   #byte_11AB9, r4  ; XREF OUT: 0x00011AB9:byte_11AB9
  FFF657BD  FB52401A0000      mov.l   #byte_1A40, r5  ; XREF OUT: 0x00001A40:byte_1A40
  FFF657C3  C347              mov.b   r7, [r4]
  FFF657C5  5B77              movu.b  r7, r7
  FFF657C7  E358              mov.l   r8, [r5]
  FFF657C9  FB42BA1A0100      mov.l   #byte_11ABA, r4  ; XREF OUT: 0x00011ABA:byte_11ABA
  FFF657CF  6107              cmp     #0, r7
  FFF657D1  14                beq.s   loc_FFF657D5  ; XREF OUT: 0xFFF657D5:loc_FFF657D5
  FFF657D2  C34A              mov.b   r10, [r4]
  FFF657D4  0C                bra.s   loc_FFF657D8  ; XREF OUT: 0xFFF657D8:loc_FFF657D8
loc_FFF657D5:
  ; XREF IN: 0xFFF657D1(Code_Near_Jump)
  FFF657D5  F84400            mov.b   #0, [r4]
loc_FFF657D8:
  ; XREF IN: 0xFFF657D4(Code_Near_Jump)
  FFF657D8  6605              mov.l   #0, r5
  FFF657DA  FB422A1A0100      mov.l   #byte_11A2A, r4  ; XREF OUT: 0x00011A2A:byte_11A2A
  FFF657E0  C345              mov.b   r5, [r4]
  FFF657E2  FB42BB1A0100      mov.l   #byte_11ABB, r4  ; XREF OUT: 0x00011ABB:byte_11ABB
  FFF657E8  C345              mov.b   r5, [r4]
  FFF657EA  FB422B1A0100      mov.l   #byte_11A2B, r4  ; XREF OUT: 0x00011A2B:byte_11A2B
  FFF657F0  C345              mov.b   r5, [r4]
  FFF657F2  FB42801A0000      mov.l   #byte_1A80, r4  ; XREF OUT: 0x00001A80:byte_1A80
  FFF657F8  5B99              movu.b  r9, r9
  FFF657FA  E345              mov.l   r5, [r4]
  FFF657FC  6109              cmp     #0, r9
  FFF657FE  1D                bne.s   loc_FFF65803  ; XREF OUT: 0xFFF65803:loc_FFF65803
  FFF657FF  6107              cmp     #0, r7
  FFF65801  200E              beq.b   loc_FFF6580F  ; XREF OUT: 0xFFF6580F:loc_FFF6580F
loc_FFF65803:
  ; XREF IN: 0xFFF657FE(Code_Near_Jump)
  FFF65803  FB42291A0100      mov.l   #byte_11A29, r4  ; XREF OUT: 0x00011A29:byte_11A29
  FFF65809  F84403            mov.b   #3, [r4]
  FFF6580C  3F6A05            rtsd    #14h, r6-r10
loc_FFF6580F:
  ; XREF IN: 0xFFF65801(Code_Near_Jump)
  FFF6580F  FB42291A0100      mov.l   #byte_11A29, r4  ; XREF OUT: 0x00011A29:byte_11A29
  FFF65815  F84401            mov.b   #1, [r4]
  FFF65818  3F6A05            rtsd    #14h, r6-r10
