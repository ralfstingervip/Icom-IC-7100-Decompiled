; ============================================================================
; Function: sub_FFF523B2
; Address:  0xFFF523B2 - 0xFFF52433 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF52516 (sub_FFF52433) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF59A61 (sub_FFF59A61) [Code_Near_Call]
;   -> 0xFFF59A6F (sub_FFF59A6F) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
; ============================================================================

sub_FFF523B2:
  ; XREF IN: 0xFFF52516(Code_Near_Call)
  FFF523B2  6E6D              pushm   r6-r13
  FFF523B4  6040              sub     #4, sp
  FFF523B6  EF17              mov.l   r1, r7
  FFF523B8  D302              mov.w   r2, 4+var_4[sp]
  FFF523BA  05A77600          bsr.a   sub_FFF59A61  ; XREF OUT: 0xFFF59A61:sub_FFF59A61
  FFF523BE  EF1C              mov.l   r1, r12
  FFF523C0  05AF7600          bsr.a   sub_FFF59A6F  ; XREF OUT: 0xFFF59A6F:sub_FFF59A6F
  FFF523C4  FB52B40D0000      mov.l   #byte_DB4, r5  ; XREF OUT: 0x00000DB4:byte_DB4
  FFF523CA  EC59              mov.l   [r5], r9
  FFF523CC  EF1B              mov.l   r1, r11
  FFF523CE  717D03            add     #3, r7, r13
  FFF523D1  FBAA8403          mov.l   #384h, r10
loc_FFF523D5:
  ; XREF IN: 0xFFF5242E(Code_Near_Jump)
  FFF523D5  5C96              movu.w  [r9], r6
  FFF523D7  76068403          cmp     #384h, r6
  FFF523DB  2255              bgeu.b  loc_FFF52430  ; XREF OUT: 0xFFF52430:loc_FFF52430
  FFF523DD  EFB1              mov.l   r11, r1
  FFF523DF  EF62              mov.l   r6, r2
  FFF523E1  05A886FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF523E5  6101              cmp     #0, r1
  FFF523E7  2143              bne.b   loc_FFF5242A  ; XREF OUT: 0xFFF5242A:loc_FFF5242A
  FFF523E9  EF68              mov.l   r6, r8
  FFF523EB  6378              mul     #7, r8
  FFF523ED  71C103            add     #3, r12, r1
  FFF523F0  4B81              add     r8, r1
  FFF523F2  6643              mov.l   #4, r3
  FFF523F4  EFD2              mov.l   r13, r2
  FFF523F6  05059202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF523FA  6101              cmp     #0, r1
  FFF523FC  212E              bne.b   loc_FFF5242A  ; XREF OUT: 0xFFF5242A:loc_FFF5242A
  FFF523FE  FF21C8            add     r12, r8, r1
  FFF52401  6633              mov.l   #3, r3
  FFF52403  EF72              mov.l   r7, r2
  FFF52405  05F69102          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF52409  6101              cmp     #0, r1
  FFF5240B  211F              bne.b   loc_FFF5242A  ; XREF OUT: 0xFFF5242A:loc_FFF5242A
  FFF5240D  FB12EDEA0000      mov.l   #byte_EAED, r1  ; XREF OUT: 0x0000EAED:byte_EAED
  FFF52413  EF62              mov.l   r6, r2
  FFF52415  057486FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF52419  5C02              movu.w  4+var_4[sp], r2
  FFF5241B  EF13              mov.l   r1, r3
  FFF5241D  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF52423  057D86FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF52427  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF5242A:
  ; XREF IN: 0xFFF523E7(Code_Near_Jump), 0xFFF523FC(Code_Near_Jump), 0xFFF5240B(Code_Near_Jump)
  FFF5242A  6229              add     #2, r9
  FFF5242C  601A              sub     #1, r10
  FFF5242E  21A7              bne.b   loc_FFF523D5  ; XREF OUT: 0xFFF523D5:loc_FFF523D5
loc_FFF52430:
  ; XREF IN: 0xFFF523DB(Code_Near_Jump)
  FFF52430  3F6D09            rtsd    #24h, r6-r13
