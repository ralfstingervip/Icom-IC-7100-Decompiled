; ============================================================================
; Function: sub_FFF06AB2
; Address:  0xFFF06AB2 - 0xFFF06B44 (size=146 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2231D (sub_FFF222FA) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF06B44 (sub_FFF06B44) [Code_Near_Call]
;   -> 0xFFF06B54 (sub_FFF06B54) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

sub_FFF06AB2:
  ; XREF IN: 0xFFF2231D(Code_Near_Call)
  FFF06AB2  6E69              pushm   r6-r9
  FFF06AB4  7100DC            add     #-24h, sp, sp
  FFF06AB7  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF06ABD  5B18              movu.b  r1, r8
  FFF06ABF  7547FF            mov.l   #-1, r7
  FFF06AC2  6609              mov.l   #0, r9
  FFF06AC4  F457              btst    #7, [r5].b
  FFF06AC6  2121              bne.b   loc_FFF06AE7  ; XREF OUT: 0xFFF06AE7:loc_FFF06AE7
  FFF06AC8  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF06ACE  EC51              mov.l   [r5], r1
  FFF06AD0  397400            bsr.w   sub_FFF06B44  ; XREF OUT: 0xFFF06B44:sub_FFF06B44
  FFF06AD3  EF17              mov.l   r1, r7
  FFF06AD5  397F00            bsr.w   sub_FFF06B54  ; XREF OUT: 0xFFF06B54:sub_FFF06B54
  FFF06AD8  EF19              mov.l   r1, r9
  FFF06ADA  FB22C1D50000      mov.l   #byte_D5C1, r2  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF06AE0  EF01              mov.l   sp, r1
  FFF06AE2  754324            mov.l   #24h, r3 ; '$'
  FFF06AE5  7F8F              smovf
loc_FFF06AE7:
  ; XREF IN: 0xFFF06AC6(Code_Near_Jump)
  FFF06AE7  EF81              mov.l   r8, r1
  FFF06AE9  396B00            bsr.w   sub_FFF06B54  ; XREF OUT: 0xFFF06B54:sub_FFF06B54
  FFF06AEC  4787              cmp     r8, r7
  FFF06AEE  2115              bne.b   loc_FFF06B03  ; XREF OUT: 0xFFF06B03:loc_FFF06B03
  FFF06AF0  6211              add     #1, r1
  FFF06AF2  5B11              movu.b  r1, r1
  FFF06AF4  6121              cmp     #2, r1
  FFF06AF6  2B04              ble.b   loc_FFF06AFA  ; XREF OUT: 0xFFF06AFA:loc_FFF06AFA
  FFF06AF8  6601              mov.l   #0, r1
loc_FFF06AFA:
  ; XREF IN: 0xFFF06AF6(Code_Near_Jump)
  FFF06AFA  FB5207BC0000      mov.l   #byte_BC07, r5  ; XREF OUT: 0x0000BC07:byte_BC07
  FFF06B00  FE0851            mov.b   r1, [r8, r5]
loc_FFF06B03:
  ; XREF IN: 0xFFF06AEE(Code_Near_Jump)
  FFF06B03  EF84              mov.l   r8, r4
  FFF06B05  EF15              mov.l   r1, r5
  FFF06B07  6606              mov.l   #0, r6
  FFF06B09  75146C            mul     #6Ch, r4 ; 'l'
  FFF06B0C  751524            mul     #24h, r5 ; '$'
  FFF06B0F  FF2145            add     r4, r5, r1
  FFF06B12  716620            add     #20h, r6, r6 ; ' '
  FFF06B15  FB22C1D50000      mov.l   #byte_D5C1, r2  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF06B1B  4B61              add     r6, r1
  FFF06B1D  754324            mov.l   #24h, r3 ; '$'
  FFF06B20  058E0A01          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF06B24  7557FF            cmp     #-1, r7
  FFF06B27  201A              beq.b   loc_FFF06B41  ; XREF OUT: 0xFFF06B41:loc_FFF06B41
  FFF06B29  EF75              mov.l   r7, r5
  FFF06B2B  EF94              mov.l   r9, r4
  FFF06B2D  75156C            mul     #6Ch, r5 ; 'l'
  FFF06B30  751424            mul     #24h, r4 ; '$'
  FFF06B33  FF2154            add     r5, r4, r1
  FFF06B36  EF02              mov.l   sp, r2
  FFF06B38  4B61              add     r6, r1
  FFF06B3A  754324            mov.l   #24h, r3 ; '$'
  FFF06B3D  05100A01          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF06B41:
  ; XREF IN: 0xFFF06B27(Code_Near_Jump)
  FFF06B41  3F690D            rtsd    #34h, r6-r9
