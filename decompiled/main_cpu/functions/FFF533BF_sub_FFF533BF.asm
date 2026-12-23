; ============================================================================
; Function: sub_FFF533BF
; Address:  0xFFF533BF - 0xFFF53466 (size=167 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5306B (sub_FFF53046) [Code_Near_Call]
;   <- 0xFFF53088 (sub_FFF53078) [Code_Near_Jump]
;   <- 0xFFF5328A (sub_FFF53238) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4D43C (sub_FFF4D43C) [Code_Near_Call]
;   -> 0xFFF4D3E5 (sub_FFF4D3E5) [Code_Near_Call]
;   -> 0xFFF4D411 (sub_FFF4D411) [Code_Near_Call]
;   -> 0xFFF4D576 (sub_FFF4D576) [Code_Near_Call]
;   -> 0xFFF4D50E (sub_FFF4D50E) [Code_Near_Call]
;   -> 0xFFF4D54B (sub_FFF4D54B) [Code_Near_Call]
; ============================================================================

sub_FFF533BF:
  ; XREF IN: 0xFFF5306B(Code_Near_Call), 0xFFF53088(Code_Near_Jump), 0xFFF5328A(Code_Near_Call)
  FFF533BF  6E6B              pushm   r6-r11
  FFF533C1  FB4262EB0000      mov.l   #byte_EB62, r4  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF533C7  5845              movu.b  [r4], r5
  FFF533C9  FB9263EB0000      mov.l   #byte_EB63, r9  ; XREF OUT: 0x0000EB63:byte_EB63
  FFF533CF  664A              mov.l   #4, r10
  FFF533D1  EF9B              mov.l   r9, r11
  FFF533D3  6105              cmp     #0, r5
  FFF533D5  213F              bne.b   loc_FFF53414  ; XREF OUT: 0xFFF53414:loc_FFF53414
  FFF533D7  FB7267EB0000      mov.l   #byte_EB67, r7  ; XREF OUT: 0x0000EB67:byte_EB67
  FFF533DD  FB82C7EB0000      mov.l   #byte_EBC7, r8  ; XREF OUT: 0x0000EBC7:byte_EBC7
  FFF533E3  FB62A7EB0000      mov.l   #byte_EBA7, r6  ; XREF OUT: 0x0000EBA7:byte_EBA7
loc_FFF533E9:
  ; XREF IN: 0xFFF53410(Code_Near_Jump)
  FFF533E9  5892              movu.b  [r9], r2
  FFF533EB  7552FF            cmp     #-1, r2
  FFF533EE  2061              beq.b   loc_FFF5344F  ; XREF OUT: 0xFFF5344F:loc_FFF5344F
  FFF533F0  EF61              mov.l   r6, r1
  FFF533F2  054AA0FF          bsr.a   sub_FFF4D43C  ; XREF OUT: 0xFFF4D43C:sub_FFF4D43C
  FFF533F6  5892              movu.b  [r9], r2
  FFF533F8  EF71              mov.l   r7, r1
  FFF533FA  05EB9FFF          bsr.a   sub_FFF4D3E5  ; XREF OUT: 0xFFF4D3E5:sub_FFF4D3E5
  FFF533FE  FD3892            movu.b  [r9+], r2
  FFF53401  EF81              mov.l   r8, r1
  FFF53403  050EA0FF          bsr.a   sub_FFF4D411  ; XREF OUT: 0xFFF4D411:sub_FFF4D411
  FFF53407  6286              add     #8, r6
  FFF53409  6288              add     #8, r8
  FFF5340B  717710            add     #10h, r7, r7
  FFF5340E  601A              sub     #1, r10
  FFF53410  21D9              bne.b   loc_FFF533E9  ; XREF OUT: 0xFFF533E9:loc_FFF533E9
  FFF53412  2E3D              bra.b   loc_FFF5344F  ; XREF OUT: 0xFFF5344F:loc_FFF5344F
loc_FFF53414:
  ; XREF IN: 0xFFF533D5(Code_Near_Jump)
  FFF53414  FB8267EB0000      mov.l   #byte_EB67, r8  ; XREF OUT: 0x0000EB67:byte_EB67
  FFF5341A  FB62C7EB0000      mov.l   #byte_EBC7, r6  ; XREF OUT: 0x0000EBC7:byte_EBC7
  FFF53420  FB72A7EB0000      mov.l   #byte_EBA7, r7  ; XREF OUT: 0x0000EBA7:byte_EBA7
loc_FFF53426:
  ; XREF IN: 0xFFF5344D(Code_Near_Jump)
  FFF53426  5892              movu.b  [r9], r2
  FFF53428  7552FF            cmp     #-1, r2
  FFF5342B  2024              beq.b   loc_FFF5344F  ; XREF OUT: 0xFFF5344F:loc_FFF5344F
  FFF5342D  EF71              mov.l   r7, r1
  FFF5342F  0547A1FF          bsr.a   sub_FFF4D576  ; XREF OUT: 0xFFF4D576:sub_FFF4D576
  FFF53433  5892              movu.b  [r9], r2
  FFF53435  EF81              mov.l   r8, r1
  FFF53437  05D7A0FF          bsr.a   sub_FFF4D50E  ; XREF OUT: 0xFFF4D50E:sub_FFF4D50E
  FFF5343B  FD3892            movu.b  [r9+], r2
  FFF5343E  EF61              mov.l   r6, r1
  FFF53440  050BA1FF          bsr.a   sub_FFF4D54B  ; XREF OUT: 0xFFF4D54B:sub_FFF4D54B
  FFF53444  6287              add     #8, r7
  FFF53446  6286              add     #8, r6
  FFF53448  718810            add     #10h, r8, r8
  FFF5344B  601A              sub     #1, r10
  FFF5344D  21D9              bne.b   loc_FFF53426  ; XREF OUT: 0xFFF53426:loc_FFF53426
loc_FFF5344F:
  ; XREF IN: 0xFFF533EE(Code_Near_Jump), 0xFFF53412(Code_Near_Jump), 0xFFF5342B(Code_Near_Jump)
  FFF5344F  6642              mov.l   #4, r2
  FFF53451  FB32FC080000      mov.l   #byte_8FC, r3  ; XREF OUT: 0x000008FC:byte_8FC
  FFF53457  EFB4              mov.l   r11, r4
loc_FFF53459:
  ; XREF IN: 0xFFF53461(Code_Near_Jump)
  FFF53459  FD3845            movu.b  [r4+], r5
  FFF5345C  FD2135            mov.w   r5, [r3+]
  FFF5345F  6012              sub     #1, r2
  FFF53461  21F8              bne.b   loc_FFF53459  ; XREF OUT: 0xFFF53459:loc_FFF53459
  FFF53463  3F6B06            rtsd    #18h, r6-r11
