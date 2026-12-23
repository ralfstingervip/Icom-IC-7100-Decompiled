; ============================================================================
; Function: sub_FFF3EFFB
; Address:  0xFFF3EFFB - 0xFFF3F0DB (size=224 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF07BC7 (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07D13 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DCE (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07EB5 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF20A57 (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF20A76 (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF21E2C (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21FCA (sub_FFF21F5D) [Code_Near_Call]
;   <- 0xFFF23B6F (sub_FFF23B50) [Code_Near_Call]
;   <- 0xFFF3EFB7 (sub_FFF3EF7E) [Code_Near_Call]
;   <- 0xFFF3F7D1 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF43615 (sub_FFF435B5) [Code_Near_Jump]
;   <- 0xFFF43659 (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF4CB23 (sub_FFF4CB1B) [Code_Near_Jump]
; Callees (18):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF3C37C (sub_FFF3C37C) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Call]
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF5A839 (sub_FFF5A839) [Code_Near_Call]
;   -> 0xFFF3C392 (sub_FFF3C392) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF3AD28 (sub_FFF3AD28) [Code_Near_Call]
;   -> 0xFFF3E76F (sub_FFF3E76F) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF3EFFB:
  ; XREF IN: 0xFFF07BC7(Code_Near_Call), 0xFFF07D13(Code_Near_Call), 0xFFF07DCE(Code_Near_Call), 0xFFF07EB5(Code_Near_Call), 0xFFF20A57(Code_Near_Call), 0xFFF20A76(Code_Near_Call), 0xFFF21E2C(Code_Near_Call), 0xFFF21FCA(Code_Near_Call), ... (+6)
  FFF3EFFB  6E67              pushm   r6-r7
  FFF3EFFD  5B16              movu.b  r1, r6
  FFF3EFFF  FB7233BF0000      mov.l   #byte_BF33, r7  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF3F005  4476              cmp     [r7], r6
  FFF3F007  3AD100            beq.w   loc_FFF3F0D8  ; XREF OUT: 0xFFF3F0D8:loc_FFF3F0D8
  FFF3F00A  0581B1FF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF3F00E  059A78FF          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF3F012  052A8DFD          bsr.a   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF3F016  05557202          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF3F01A  05590103          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF3F01E  05D89802          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF3F022  6106              cmp     #0, r6
  FFF3F024  205D              beq.b   loc_FFF3F081  ; XREF OUT: 0xFFF3F081:loc_FFF3F081
  FFF3F026  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F02C  FB126CBB0000      mov.l   #byte_BB6C, r1  ; XREF OUT: 0x0000BB6C:byte_BB6C
  FFF3F032  754349            mov.l   #49h, r3 ; 'I'
  FFF3F035  7F8F              smovf
  FFF3F037  FB4207D40000      mov.l   #byte_D407, r4  ; XREF OUT: 0x0000D407:byte_D407
  FFF3F03D  FB52B5BB0000      mov.l   #byte_BBB5, r5  ; XREF OUT: 0x0000BBB5:byte_BBB5
  FFF3F043  E045              mov.l   [r4], [r5]
  FFF3F045  FB12EBBD0000      mov.l   #byte_BDEB, r1  ; XREF OUT: 0x0000BDEB:byte_BDEB
  FFF3F04B  FB22A3BD0000      mov.l   #byte_BDA3, r2  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3F051  754318            mov.l   #18h, r3
  FFF3F054  7F8F              smovf
  FFF3F056  C376              mov.b   r6, [r7]
  FFF3F058  0524D3FF          bsr.a   sub_FFF3C37C  ; XREF OUT: 0xFFF3C37C:sub_FFF3C37C
  FFF3F05C  3965FF            bsr.w   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
  FFF3F05F  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3F065  B949              movu.w  0Ah[r4], r1
  FFF3F067  055397FE          bsr.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
  FFF3F06B  05F325FE          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF3F06F  6101              cmp     #0, r1
  FFF3F071  12                beq.s   loc_FFF3F07B  ; XREF OUT: 0xFFF3F07B:loc_FFF3F07B
  FFF3F072  754246            mov.l   #46h, r2 ; 'F'
  FFF3F075  6621              mov.l   #2, r1
  FFF3F077  05685EFE          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
loc_FFF3F07B:
  ; XREF IN: 0xFFF3F071(Code_Near_Jump)
  FFF3F07B  05AFE700          bsr.a   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF3F07F  2E55              bra.b   loc_FFF3F0D4  ; XREF OUT: 0xFFF3F0D4:loc_FFF3F0D4
loc_FFF3F081:
  ; XREF IN: 0xFFF3F024(Code_Near_Jump)
  FFF3F081  6601              mov.l   #0, r1
  FFF3F083  05B6B701          bsr.a   sub_FFF5A839  ; XREF OUT: 0xFFF5A839:sub_FFF5A839
  FFF3F087  C376              mov.b   r6, [r7]
  FFF3F089  0509D3FF          bsr.a   sub_FFF3C392  ; XREF OUT: 0xFFF3C392:sub_FFF3C392
  FFF3F08D  FB226CBB0000      mov.l   #byte_BB6C, r2  ; XREF OUT: 0x0000BB6C:byte_BB6C
  FFF3F093  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F099  754349            mov.l   #49h, r3 ; 'I'
  FFF3F09C  7F8F              smovf
  FFF3F09E  FB42B5BB0000      mov.l   #byte_BBB5, r4  ; XREF OUT: 0x0000BBB5:byte_BBB5
  FFF3F0A4  FB5207D40000      mov.l   #byte_D407, r5  ; XREF OUT: 0x0000D407:byte_D407
  FFF3F0AA  E045              mov.l   [r4], [r5]
  FFF3F0AC  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3F0B2  FB22EBBD0000      mov.l   #byte_BDEB, r2  ; XREF OUT: 0x0000BDEB:byte_BDEB
  FFF3F0B8  754318            mov.l   #18h, r3
  FFF3F0BB  7F8F              smovf
  FFF3F0BD  3958FE            bsr.w   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF3F0C0  0568BCFF          bsr.a   sub_FFF3AD28  ; XREF OUT: 0xFFF3AD28:sub_FFF3AD28
  FFF3F0C4  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3F0CA  B94D              movu.w  0Ah[r4], r5
  FFF3F0CC  755518            cmp     #18h, r5
  FFF3F0CF  1D                bne.s   loc_FFF3F0D4  ; XREF OUT: 0xFFF3F0D4:loc_FFF3F0D4
  FFF3F0D0  059FF6FF          bsr.a   sub_FFF3E76F  ; XREF OUT: 0xFFF3E76F:sub_FFF3E76F
loc_FFF3F0D4:
  ; XREF IN: 0xFFF3F07F(Code_Near_Jump), 0xFFF3F0CF(Code_Near_Jump)
  FFF3F0D4  051103FD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF3F0D8:
  ; XREF IN: 0xFFF3F007(Code_Near_Jump)
  FFF3F0D8  3F6702            rtsd    #8, r6-r7
