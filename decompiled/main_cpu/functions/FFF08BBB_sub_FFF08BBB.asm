; ============================================================================
; Function: sub_FFF08BBB
; Address:  0xFFF08BBB - 0xFFF08C33 (size=120 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A563 (sub_FFF1A563) [Code_Near_Call]
;   -> 0xFFF1A68E (sub_FFF1A68E) [Code_Near_Call]
;   -> 0xFFF1A6AC (sub_FFF1A6AC) [Code_Near_Call]
; ============================================================================

sub_FFF08BBB:
  ; XREF IN: 0xFFF7DB24(Data_Offset)
  FFF08BBB  6E69              pushm   r6-r9
  FFF08BBD  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF08BC3  5845              movu.b  [r4], r5
  FFF08BC5  6628              mov.l   #2, r8
  FFF08BC7  6115              cmp     #1, r5
  FFF08BC9  2165              bne.b   loc_FFF08C2E  ; XREF OUT: 0xFFF08C2E:loc_FFF08C2E
  FFF08BCB  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF08BD1  B0D9              movu.b  3[r5], r1
  FFF08BD3  3914F7            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF08BD6  EF19              mov.l   r1, r9
  FFF08BD8  7551FF            cmp     #-1, r1
  FFF08BDB  2053              beq.b   loc_FFF08C2E  ; XREF OUT: 0xFFF08C2E:loc_FFF08C2E
  FFF08BDD  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF08BE3  B241              movu.b  8[r4], r1
  FFF08BE5  F54709            btst    #7, 9[r4].b
  FFF08BE8  FCDB22            scgeu.l r2
  FFF08BEB  64F1              and     #0Fh, r1
  FFF08BED  059A5800          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF08BF1  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF08BF7  B245              movu.b  8[r4], r5
  FFF08BF9  EF16              mov.l   r1, r6
  FFF08BFB  6845              shlr    #4, r5
  FFF08BFD  5B57              movu.b  r5, r7
  FFF08BFF  05641901          bsr.a   sub_FFF1A563  ; XREF OUT: 0xFFF1A563:sub_FFF1A563
  FFF08C03  4719              cmp     r1, r9
  FFF08C05  2A29              bgt.b   loc_FFF08C2E  ; XREF OUT: 0xFFF08C2E:loc_FFF08C2E
  FFF08C07  EF65              mov.l   r6, r5
  FFF08C09  6335              mul     #3, r5
  FFF08C0B  FB4242C10000      mov.l   #byte_C142, r4  ; XREF OUT: 0x0000C142:byte_C142
  FFF08C11  4B75              add     r7, r5
  FFF08C13  FE0549            mov.b   r9, [r5, r4]
  FFF08C16  EF61              mov.l   r6, r1
  FFF08C18  EF72              mov.l   r7, r2
  FFF08C1A  05741A01          bsr.a   sub_FFF1A68E  ; XREF OUT: 0xFFF1A68E:sub_FFF1A68E
  FFF08C1E  058E1A01          bsr.a   sub_FFF1A6AC  ; XREF OUT: 0xFFF1A6AC:sub_FFF1A6AC
  FFF08C22  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08C28  F056              bset    #6, [r5].b
  FFF08C2A  F054              bset    #4, [r5].b
  FFF08C2C  6608              mov.l   #0, r8
loc_FFF08C2E:
  ; XREF IN: 0xFFF08BC9(Code_Near_Jump), 0xFFF08BDB(Code_Near_Jump), 0xFFF08C05(Code_Near_Jump)
  FFF08C2E  EF81              mov.l   r8, r1
  FFF08C30  3F6904            rtsd    #10h, r6-r9
