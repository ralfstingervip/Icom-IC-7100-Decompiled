; ============================================================================
; Function: sub_FFF0F1D8
; Address:  0xFFF0F1D8 - 0xFFF0F26C (size=148 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF0F189 (sub_FFF0F189) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF0F1BF (sub_FFF0F1BF) [Code_Near_Call]
;   -> 0xFFF0EC0B (sub_FFF0EC0B) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF0F1D8:
  ; XREF IN: 0xFFF7F56C(Data_Offset)
  FFF0F1D8  6E68              pushm   r6-r8
  FFF0F1DA  39AFFF            bsr.w   sub_FFF0F189  ; XREF OUT: 0xFFF0F189:sub_FFF0F189
  FFF0F1DD  6628              mov.l   #2, r8
  FFF0F1DF  6101              cmp     #0, r1
  FFF0F1E1  2076              beq.b   loc_FFF0F257  ; XREF OUT: 0xFFF0F257:loc_FFF0F257
  FFF0F1E3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F1E9  F55640            btst    #6, 40h[r5].b
  FFF0F1EC  FCDB52            scgeu.l r5
  FFF0F1EF  6C25              shll    #2, r5
  FFF0F1F1  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF0F1F7  4835              add     [r3], r5
  FFF0F1F9  5B57              movu.b  r5, r7
  FFF0F1FB  EF75              mov.l   r7, r5
  FFF0F1FD  FB128ED10000      mov.l   #byte_D18E, r1  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF0F203  751546            mul     #46h, r5 ; 'F'
  FFF0F206  4B51              add     r5, r1
  FFF0F208  6603              mov.l   #0, r3
  FFF0F20A  754246            mov.l   #46h, r2 ; 'F'
  FFF0F20D  057AC100          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF0F211  711600            add     #0, r1, r6
  FFF0F214  2043              beq.b   loc_FFF0F257  ; XREF OUT: 0xFFF0F257:loc_FFF0F257
  FFF0F216  39A9FF            bsr.w   sub_FFF0F1BF  ; XREF OUT: 0xFFF0F1BF:sub_FFF0F1BF
  FFF0F219  6101              cmp     #0, r1
  FFF0F21B  2029              beq.b   loc_FFF0F244  ; XREF OUT: 0xFFF0F244:loc_FFF0F244
  FFF0F21D  EF75              mov.l   r7, r5
  FFF0F21F  751546            mul     #46h, r5 ; 'F'
  FFF0F222  FB128ED10000      mov.l   #byte_D18E, r1  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF0F228  4B51              add     r5, r1
  FFF0F22A  EF62              mov.l   r6, r2
  FFF0F22C  39DFF9            bsr.w   sub_FFF0EC0B  ; XREF OUT: 0xFFF0EC0B:sub_FFF0EC0B
  FFF0F22F  FB226CF2F0FF      mov.l   #sub_FFF0F26C, r2  ; XREF OUT: 0xFFF0F26C:sub_FFF0F26C
  FFF0F235  6604              mov.l   #0, r4
  FFF0F237  754325            mov.l   #25h, r3 ; '%'
  FFF0F23A  EF21              mov.l   r2, r1
  FFF0F23C  0514FA00          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF0F240  6618              mov.l   #1, r8
  FFF0F242  2E25              bra.b   loc_FFF0F267  ; XREF OUT: 0xFFF0F267:loc_FFF0F267
loc_FFF0F244:
  ; XREF IN: 0xFFF0F21B(Code_Near_Jump)
  FFF0F244  FB2282F2F0FF      mov.l   #sub_FFF0F282, r2  ; XREF OUT: 0xFFF0F282:sub_FFF0F282
  FFF0F24A  6604              mov.l   #0, r4
  FFF0F24C  754325            mov.l   #25h, r3 ; '%'
  FFF0F24F  EF21              mov.l   r2, r1
  FFF0F251  05FFF900          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF0F255  2E12              bra.b   loc_FFF0F267  ; XREF OUT: 0xFFF0F267:loc_FFF0F267
loc_FFF0F257:
  ; XREF IN: 0xFFF0F1E1(Code_Near_Jump), 0xFFF0F214(Code_Near_Jump)
  FFF0F257  6602              mov.l   #0, r2
  FFF0F259  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF0F25F  6614              mov.l   #1, r4
  FFF0F261  EF23              mov.l   r2, r3
  FFF0F263  05EDF900          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF0F267:
  ; XREF IN: 0xFFF0F242(Code_Near_Jump), 0xFFF0F255(Code_Near_Jump)
  FFF0F267  EF81              mov.l   r8, r1
  FFF0F269  3F6803            rtsd    #0Ch, r6-r8
