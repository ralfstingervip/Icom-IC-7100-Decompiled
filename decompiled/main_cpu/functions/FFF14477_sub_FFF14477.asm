; ============================================================================
; Function: sub_FFF14477
; Address:  0xFFF14477 - 0xFFF1453E (size=199 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF14454 (sub_FFF1443A) [Code_Near_Call]
;   <- 0xFFF28E7E (sub_FFF28C7C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AC14 (sub_FFF1AC14) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF1435A (sub_FFF1435A) [Code_Near_Call]
; ============================================================================

sub_FFF14477:
  ; XREF IN: 0xFFF14454(Code_Near_Call), 0xFFF28E7E(Code_Near_Call)
  FFF14477  6E69              pushm   r6-r9
  FFF14479  6080              sub     #8, sp
  FFF1447B  FB52B98D0000      mov.l   #byte_8DB9, r5  ; XREF OUT: 0x00008DB9:byte_8DB9
  FFF14481  F457              btst    #7, [r5].b
  FFF14483  2124              bne.b   loc_FFF144A7  ; XREF OUT: 0xFFF144A7:loc_FFF144A7
  FFF14485  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF1448B  B0DC              movu.b  3[r5], r4
  FFF1448D  FB32BA8D0000      mov.l   #byte_8DBA, r3  ; XREF OUT: 0x00008DBA:byte_8DBA
  FFF14493  4434              cmp     [r3], r4
  FFF14495  2805              bge.b   loc_FFF1449A  ; XREF OUT: 0xFFF1449A:loc_FFF1449A
  FFF14497  38A400            bra.w   loc_FFF1453B  ; XREF OUT: 0xFFF1453B:loc_FFF1453B
loc_FFF1449A:
  ; XREF IN: 0xFFF14495(Code_Near_Jump)
  FFF1449A  FB4228DA0000      mov.l   #byte_DA28, r4  ; XREF OUT: 0x0000DA28:byte_DA28
  FFF144A0  5845              movu.b  [r4], r5
  FFF144A2  6105              cmp     #0, r5
  FFF144A4  3B9700            bne.w   loc_FFF1453B  ; XREF OUT: 0xFFF1453B:loc_FFF1453B
loc_FFF144A7:
  ; XREF IN: 0xFFF14483(Code_Near_Jump)
  FFF144A7  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF144AD  FB92CA2C0000      mov.l   #byte_2CCA, r9  ; XREF OUT: 0x00002CCA:byte_2CCA
  FFF144B3  3C5300            mov.b   #0, 3[r5]
  FFF144B6  5C95              movu.w  [r9], r5
  FFF144B8  FBF230050000      mov.l   #byte_530, r15  ; XREF OUT: 0x00000530:byte_530
  FFF144BE  715420            add     #20h, r5, r4 ; ' '
  FFF144C1  D394              mov.w   r4, [r9]
  FFF144C3  EDF403            mov.l   0Ch[r15], r4
  FFF144C6  6618              mov.l   #1, r8
  FFF144C8  754320            mov.l   #20h, r3 ; ' '
  FFF144CB  755420            cmp     #20h, r4 ; ' '
  FFF144CE  2204              bgeu.b  loc_FFF144D2  ; XREF OUT: 0xFFF144D2:loc_FFF144D2
  FFF144D0  EF43              mov.l   r4, r3
loc_FFF144D2:
  ; XREF IN: 0xFFF144CE(Code_Near_Jump)
  FFF144D2  5B33              movu.b  r3, r3
  FFF144D4  FF0734            sub     r3, r4, r7
  FFF144D7  ECF4              mov.l   [r15], r4
  FFF144D9  E7F703            mov.l   r7, 0Ch[r15]
  FFF144DC  4B54              add     r5, r4
  FFF144DE  A00C              mov.l   r4, 8+var_4[sp]
  FFF144E0  EDF401            mov.l   4[r15], r4
  FFF144E3  EF02              mov.l   sp, r2
  FFF144E5  4B54              add     r5, r4
  FFF144E7  E304              mov.l   r4, 8+var_8[sp]
  FFF144E9  710104            add     #8+var_4, sp, r1
  FFF144EC  05286700          bsr.a   sub_FFF1AC14  ; XREF OUT: 0xFFF1AC14:sub_FFF1AC14
  FFF144F0  5B11              movu.b  r1, r1
  FFF144F2  6101              cmp     #0, r1
  FFF144F4  2024              beq.b   loc_FFF14518  ; XREF OUT: 0xFFF14518:loc_FFF14518
  FFF144F6  EF16              mov.l   r1, r6
  FFF144F8  EF13              mov.l   r1, r3
  FFF144FA  A80A              mov.l   8+var_4[sp], r2
  FFF144FC  EC01              mov.l   8+var_8[sp], r1
  FFF144FE  7F8F              smovf
  FFF14500  FBF230050000      mov.l   #byte_530, r15  ; XREF OUT: 0x00000530:byte_530
  FFF14506  ECF4              mov.l   [r15], r4
  FFF14508  A80A              mov.l   8+var_4[sp], r2
  FFF1450A  EDF102            mov.l   8[r15], r1
  FFF1450D  FF0542            sub     r4, r2, r5
  FFF14510  4B51              add     r5, r1
  FFF14512  EF63              mov.l   r6, r3
  FFF14514  05393000          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF14518:
  ; XREF IN: 0xFFF144F4(Code_Near_Jump)
  FFF14518  6107              cmp     #0, r7
  FFF1451A  13                beq.s   loc_FFF1451D  ; XREF OUT: 0xFFF1451D:loc_FFF1451D
  FFF1451B  6608              mov.l   #0, r8
loc_FFF1451D:
  ; XREF IN: 0xFFF1451A(Code_Near_Jump)
  FFF1451D  6108              cmp     #0, r8
  FFF1451F  201C              beq.b   loc_FFF1453B  ; XREF OUT: 0xFFF1453B:loc_FFF1453B
  FFF14521  FB32B88D0000      mov.l   #byte_8DB8, r3  ; XREF OUT: 0x00008DB8:byte_8DB8
  FFF14527  5835              movu.b  [r3], r5
  FFF14529  6215              add     #1, r5
  FFF1452B  5B54              movu.b  r5, r4
  FFF1452D  6154              cmp     #5, r4
  FFF1452F  2504              bleu.b  loc_FFF14533  ; XREF OUT: 0xFFF14533:loc_FFF14533
  FFF14531  6604              mov.l   #0, r4
loc_FFF14533:
  ; XREF IN: 0xFFF1452F(Code_Near_Jump)
  FFF14533  C334              mov.b   r4, [r3]
  FFF14535  3925FE            bsr.w   sub_FFF1435A  ; XREF OUT: 0xFFF1435A:sub_FFF1435A
  FFF14538  F89500            mov.w   #0, [r9]
loc_FFF1453B:
  ; XREF IN: 0xFFF14497(Code_Near_Jump), 0xFFF144A4(Code_Near_Jump), 0xFFF1451F(Code_Near_Jump)
  FFF1453B  3F6906            rtsd    #18h, r6-r9
