; ============================================================================
; Function: sub_FFF45F85
; Address:  0xFFF45F85 - 0xFFF45FCC (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06322 (sub_FFF062B6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF45EE3 (sub_FFF45EE3) [Code_Near_Call]
;   -> 0xFFF45F0B (sub_FFF45F0B) [Code_Near_Call]
; ============================================================================

sub_FFF45F85:
  ; XREF IN: 0xFFF06322(Code_Near_Call)
  FFF45F85  6E69              pushm   r6-r9
  FFF45F87  60C0              sub     #0Ch, sp
  FFF45F89  6618              mov.l   #1, r8
  FFF45F8B  711704            add     #4, r1, r7
  FFF45F8E  754920            mov.l   #20h, r9 ; ' '
  FFF45F91  710602            add     #0Ch+var_A, sp, r6
loc_FFF45F94:
  ; XREF IN: 0xFFF45FC5(Code_Near_Jump)
  FFF45F94  F809CF0A          mov.w   #0ACFh, 0Ch+var_C[sp]
  FFF45F98  6683              mov.l   #8, r3
  FFF45F9A  EF72              mov.l   r7, r2
  FFF45F9C  EF61              mov.l   r6, r1
  FFF45F9E  7F8F              smovf
  FFF45FA0  3C0AFF            mov.b   #-1, 0Ch+var_2[sp]
  FFF45FA3  66B2              mov.l   #0Bh, r2
  FFF45FA5  EF01              mov.l   sp, r1
  FFF45FA7  393CFF            bsr.w   sub_FFF45EE3  ; XREF OUT: 0xFFF45EE3:sub_FFF45EE3
  FFF45FAA  75421E            mov.l   #1Eh, r2
  FFF45FAD  EF01              mov.l   sp, r1
  FFF45FAF  395CFF            bsr.w   sub_FFF45F0B  ; XREF OUT: 0xFFF45F0B:sub_FFF45F0B
  FFF45FB2  6287              add     #8, r7
  FFF45FB4  6101              cmp     #0, r1
  FFF45FB6  1A                bne.s   loc_FFF45FC0  ; XREF OUT: 0xFFF45FC0:loc_FFF45FC0
  FFF45FB7  5805              movu.b  0Ch+var_C[sp], r5
  FFF45FB9  7555CE            cmp     #-32h, r5
  FFF45FBC  1C                bne.s   loc_FFF45FC0  ; XREF OUT: 0xFFF45FC0:loc_FFF45FC0
  FFF45FBD  6608              mov.l   #0, r8
  FFF45FBF  0C                bra.s   loc_FFF45FC3  ; XREF OUT: 0xFFF45FC3:loc_FFF45FC3
loc_FFF45FC0:
  ; XREF IN: 0xFFF45FB6(Code_Near_Jump), 0xFFF45FBC(Code_Near_Jump)
  FFF45FC0  6108              cmp     #0, r8
  FFF45FC2  1D                bne.s   loc_FFF45FC7  ; XREF OUT: 0xFFF45FC7:loc_FFF45FC7
loc_FFF45FC3:
  ; XREF IN: 0xFFF45FBF(Code_Near_Jump)
  FFF45FC3  6019              sub     #1, r9
  FFF45FC5  21CF              bne.b   loc_FFF45F94  ; XREF OUT: 0xFFF45F94:loc_FFF45F94
loc_FFF45FC7:
  ; XREF IN: 0xFFF45FC2(Code_Near_Jump)
  FFF45FC7  EF81              mov.l   r8, r1
  FFF45FC9  3F6907            rtsd    #1Ch, r6-r9
