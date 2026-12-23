; ============================================================================
; Function: sub_FFF49CD3
; Address:  0xFFF49CD3 - 0xFFF49D8A (size=183 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49A45 (sub_FFF499A6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF49CD3:
  ; XREF IN: 0xFFF49A45(Code_Near_Call)
  FFF49CD3  6E67              pushm   r6-r7
  FFF49CD5  EF26              mov.l   r2, r6
  FFF49CD7  EF17              mov.l   r1, r7
  FFF49CD9  EF21              mov.l   r2, r1
  FFF49CDB  6643              mov.l   #4, r3
  FFF49CDD  7542FF            mov.l   #-1, r2
  FFF49CE0  7F88              sstr.b
  FFF49CE2  5875              movu.b  [r7], r5
  FFF49CE4  755521            cmp     #21h, r5 ; '!'
  FFF49CE7  3A9E00            beq.w   loc_FFF49D85  ; XREF OUT: 0xFFF49D85:loc_FFF49D85
  FFF49CEA  75552F            cmp     #2Fh, r5 ; '/'
  FFF49CED  3B9300            bne.w   loc_FFF49D80  ; XREF OUT: 0xFFF49D80:loc_FFF49D80
  FFF49CF0  B1FD              movu.b  7[r7], r5
  FFF49CF2  75557A            cmp     #7Ah, r5 ; 'z'
  FFF49CF5  200D              beq.b   loc_FFF49D02  ; XREF OUT: 0xFFF49D02:loc_FFF49D02
  FFF49CF7  75552F            cmp     #2Fh, r5 ; '/'
  FFF49CFA  10                beq.s   loc_FFF49D02  ; XREF OUT: 0xFFF49D02:loc_FFF49D02
  FFF49CFB  755568            cmp     #68h, r5 ; 'h'
  FFF49CFE  2041              beq.b   loc_FFF49D3F  ; XREF OUT: 0xFFF49D3F:loc_FFF49D3F
  FFF49D00  2E7B              bra.b   loc_FFF49D7B  ; XREF OUT: 0xFFF49D7B:loc_FFF49D7B
loc_FFF49D02:
  ; XREF IN: 0xFFF49CF5(Code_Near_Jump), 0xFFF49CFA(Code_Near_Jump)
  FFF49D02  717201            add     #1, r7, r2
  FFF49D05  6623              mov.l   #2, r3
  FFF49D07  EF61              mov.l   r6, r1
  FFF49D09  050812FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49D0D  717203            add     #3, r7, r2
  FFF49D10  716101            add     #1, r6, r1
  FFF49D13  6623              mov.l   #2, r3
  FFF49D15  05FC11FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49D19  717205            add     #5, r7, r2
  FFF49D1C  716102            add     #2, r6, r1
  FFF49D1F  6623              mov.l   #2, r3
  FFF49D21  05F011FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49D25  5861              movu.b  [r6], r1
  FFF49D27  05A20CFD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49D2B  C361              mov.b   r1, [r6]
  FFF49D2D  B069              movu.b  1[r6], r1
  FFF49D2F  059A0CFD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49D33  8069              mov.b   r1, 1[r6]
  FFF49D35  B0E1              movu.b  2[r6], r1
  FFF49D37  05920CFD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49D3B  80E1              mov.b   r1, 2[r6]
  FFF49D3D  2E3E              bra.b   loc_FFF49D7B  ; XREF OUT: 0xFFF49D7B:loc_FFF49D7B
loc_FFF49D3F:
  ; XREF IN: 0xFFF49CFE(Code_Near_Jump)
  FFF49D3F  717201            add     #1, r7, r2
  FFF49D42  716101            add     #1, r6, r1
  FFF49D45  6623              mov.l   #2, r3
  FFF49D47  05CA11FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49D4B  717203            add     #3, r7, r2
  FFF49D4E  716102            add     #2, r6, r1
  FFF49D51  6623              mov.l   #2, r3
  FFF49D53  05BE11FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49D57  717205            add     #5, r7, r2
  FFF49D5A  716103            add     #3, r6, r1
  FFF49D5D  6623              mov.l   #2, r3
  FFF49D5F  05B211FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49D63  B069              movu.b  1[r6], r1
  FFF49D65  05640CFD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49D69  8069              mov.b   r1, 1[r6]
  FFF49D6B  B0E1              movu.b  2[r6], r1
  FFF49D6D  055C0CFD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49D71  80E1              mov.b   r1, 2[r6]
  FFF49D73  B0E9              movu.b  3[r6], r1
  FFF49D75  05540CFD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49D79  80E9              mov.b   r1, 3[r6]
loc_FFF49D7B:
  ; XREF IN: 0xFFF49D00(Code_Near_Jump), 0xFFF49D3D(Code_Near_Jump)
  FFF49D7B  6681              mov.l   #8, r1
  FFF49D7D  3F6702            rtsd    #8, r6-r7
loc_FFF49D80:
  ; XREF IN: 0xFFF49CED(Code_Near_Jump)
  FFF49D80  6601              mov.l   #0, r1
  FFF49D82  3F6702            rtsd    #8, r6-r7
loc_FFF49D85:
  ; XREF IN: 0xFFF49CE7(Code_Near_Jump)
  FFF49D85  6611              mov.l   #1, r1
  FFF49D87  3F6702            rtsd    #8, r6-r7
