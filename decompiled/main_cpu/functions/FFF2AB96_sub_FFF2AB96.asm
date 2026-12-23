; ============================================================================
; Function: sub_FFF2AB96
; Address:  0xFFF2AB96 - 0xFFF2AC55 (size=191 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF07BCD (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07D19 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DD4 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07EBB (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF21E32 (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21E62 (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21FE2 (sub_FFF21F5D) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF2ADFE (sub_FFF2ADFE) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
; ============================================================================

sub_FFF2AB96:
  ; XREF IN: 0xFFF07BCD(Code_Near_Call), 0xFFF07D19(Code_Near_Call), 0xFFF07DD4(Code_Near_Call), 0xFFF07EBB(Code_Near_Call), 0xFFF21E32(Code_Near_Call), 0xFFF21E62(Code_Near_Call), 0xFFF21FE2(Code_Near_Call)
  FFF2AB96  7EA6              push.l  r6
  FFF2AB98  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AB9E  F5474A            btst    #7, 4Ah[r4].b
  FFF2ABA1  FCDB52            scgeu.l r5
  FFF2ABA4  5B16              movu.b  r1, r6
  FFF2ABA6  4765              cmp     r6, r5
  FFF2ABA8  3AAA00            beq.w   loc_FFF2AC52  ; XREF OUT: 0xFFF2AC52:loc_FFF2AC52
  FFF2ABAB  7C05              btst    #0, r5
  FFF2ABAD  FCFD434A          bmltu   #7, 4Ah[r4].b
  FFF2ABB1  05F7BC00          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF2ABB5  6106              cmp     #0, r6
  FFF2ABB7  2053              beq.b   loc_FFF2AC0A  ; XREF OUT: 0xFFF2AC0A:loc_FFF2AC0A
  FFF2ABB9  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2ABBF  FB1223BB0000      mov.l   #byte_BB23, r1  ; XREF OUT: 0x0000BB23:byte_BB23
  FFF2ABC5  754349            mov.l   #49h, r3 ; 'I'
  FFF2ABC8  7F8F              smovf
  FFF2ABCA  FB12D3BD0000      mov.l   #byte_BDD3, r1  ; XREF OUT: 0x0000BDD3:byte_BDD3
  FFF2ABD0  FB22A3BD0000      mov.l   #byte_BDA3, r2  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF2ABD6  754318            mov.l   #18h, r3
  FFF2ABD9  7F8F              smovf
  FFF2ABDB  FB5224BB0000      mov.l   #byte_BB24, r5  ; XREF OUT: 0x0000BB24:byte_BB24
  FFF2ABE1  EC51              mov.l   [r5], r1
  FFF2ABE3  05F24801          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF2ABE7  6121              cmp     #2, r1
  FFF2ABE9  210F              bne.b   loc_FFF2ABF8  ; XREF OUT: 0xFFF2ABF8:loc_FFF2ABF8
  FFF2ABEB  FB5221BB0000      mov.l   #byte_BB21, r5  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF2ABF1  B059              movu.b  1[r5], r1
  FFF2ABF3  71116C            add     #6Ch, r1, r1 ; 'l'
  FFF2ABF6  2E0D              bra.b   loc_FFF2AC03  ; XREF OUT: 0xFFF2AC03:loc_FFF2AC03
loc_FFF2ABF8:
  ; XREF IN: 0xFFF2ABE9(Code_Near_Jump)
  FFF2ABF8  FB4221BB0000      mov.l   #byte_BB21, r4  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF2ABFE  5845              movu.b  [r4], r5
  FFF2AC00  71516A            add     #6Ah, r5, r1 ; 'j'
loc_FFF2AC03:
  ; XREF IN: 0xFFF2ABF6(Code_Near_Jump)
  FFF2AC03  5B11              movu.b  r1, r1
  FFF2AC05  39F901            bsr.w   sub_FFF2ADFE  ; XREF OUT: 0xFFF2ADFE:sub_FFF2ADFE
  FFF2AC08  2E24              bra.b   loc_FFF2AC2C  ; XREF OUT: 0xFFF2AC2C:loc_FFF2AC2C
loc_FFF2AC0A:
  ; XREF IN: 0xFFF2ABB7(Code_Near_Jump)
  FFF2AC0A  FB2223BB0000      mov.l   #byte_BB23, r2  ; XREF OUT: 0x0000BB23:byte_BB23
  FFF2AC10  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AC16  754349            mov.l   #49h, r3 ; 'I'
  FFF2AC19  7F8F              smovf
  FFF2AC1B  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF2AC21  FB22D3BD0000      mov.l   #byte_BDD3, r2  ; XREF OUT: 0x0000BDD3:byte_BDD3
  FFF2AC27  754318            mov.l   #18h, r3
  FFF2AC2A  7F8F              smovf
loc_FFF2AC2C:
  ; XREF IN: 0xFFF2AC08(Code_Near_Jump)
  FFF2AC2C  05E94201          bsr.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF2AC30  6611              mov.l   #1, r1
  FFF2AC32  0527DBFF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF2AC36  0535B603          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF2AC3A  05394504          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2AC3E  05B8DC03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF2AC42  056794FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF2AC46  05201901          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF2AC4A  05381901          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2AC4E  055A1901          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
loc_FFF2AC52:
  ; XREF IN: 0xFFF2ABA8(Code_Near_Jump)
  FFF2AC52  3F6601            rtsd    #4, r6-r6
