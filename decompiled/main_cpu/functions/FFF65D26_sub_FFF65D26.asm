; ============================================================================
; Function: sub_FFF65D26
; Address:  0xFFF65D26 - 0xFFF65DE6 (size=192 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF668FD (sub_FFF667B6) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54DF9 (sub_FFF54DF9) [Code_Near_Call]
;   -> 0xFFF54E12 (sub_FFF54E12) [Code_Near_Call]
;   -> 0xFFF54E2B (sub_FFF54E2B) [Code_Near_Call]
;   -> 0xFFF65B7E (sub_FFF65B7E) [Code_Near_Call]
; ============================================================================

sub_FFF65D26:
  ; XREF IN: 0xFFF668FD(Code_Near_Call)
  FFF65D26  6E67              pushm   r6-r7
  FFF65D28  EF17              mov.l   r1, r7
  FFF65D2A  050A8CFD          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF65D2E  05E48CFD          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF65D32  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF65D38  F454              btst    #4, [r5].b
  FFF65D3A  FCD072            scgeu.b [r7]
  FFF65D3D  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF65D43  B154              movu.b  4[r5], r4
  FFF65D45  64F4              and     #0Fh, r4
  FFF65D47  80F4              mov.b   r4, 2[r7]
  FFF65D49  F55705            btst    #7, 5[r5].b
  FFF65D4C  FCD17203          scgeu.b 3[r7]
  FFF65D50  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF65D56  F457              btst    #7, [r5].b
  FFF65D58  210C              bne.b   loc_FFF65D64  ; XREF OUT: 0xFFF65D64:loc_FFF65D64
  FFF65D5A  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF65D60  E44701            mov.l   [r4], 4[r7]
  FFF65D63  0C                bra.s   loc_FFF65D67  ; XREF OUT: 0xFFF65D67:loc_FFF65D67
loc_FFF65D64:
  ; XREF IN: 0xFFF65D58(Code_Near_Jump)
  FFF65D64  3E7100            mov.l   #0, 4[r7]
loc_FFF65D67:
  ; XREF IN: 0xFFF65D63(Code_Near_Jump)
  FFF65D67  5875              movu.b  [r7], r5
  FFF65D69  6105              cmp     #0, r5
  FFF65D6B  200C              beq.b   loc_FFF65D77  ; XREF OUT: 0xFFF65D77:loc_FFF65D77
  FFF65D6D  FB42BCD50000      mov.l   #byte_D5BC, r4  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF65D73  C44701            mov.b   [r4], 1[r7]
  FFF65D76  0C                bra.s   loc_FFF65D7A  ; XREF OUT: 0xFFF65D7A:loc_FFF65D7A
loc_FFF65D77:
  ; XREF IN: 0xFFF65D6B(Code_Near_Jump)
  FFF65D77  3C7100            mov.b   #0, 1[r7]
loc_FFF65D7A:
  ; XREF IN: 0xFFF65D76(Code_Near_Jump)
  FFF65D7A  054FF0FE          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF65D7E  6111              cmp     #1, r1
  FFF65D80  2124              bne.b   loc_FFF65DA4  ; XREF OUT: 0xFFF65DA4:loc_FFF65DA4
  FFF65D82  05B4F0FE          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF65D86  EF16              mov.l   r1, r6
  FFF65D88  717108            add     #8, r7, r1
  FFF65D8B  EF62              mov.l   r6, r2
  FFF65D8D  056CF0FE          bsr.a   sub_FFF54DF9  ; XREF OUT: 0xFFF54DF9:sub_FFF54DF9
  FFF65D91  71710C            add     #0Ch, r7, r1
  FFF65D94  EF62              mov.l   r6, r2
  FFF65D96  057CF0FE          bsr.a   sub_FFF54E12  ; XREF OUT: 0xFFF54E12:sub_FFF54E12
  FFF65D9A  EF61              mov.l   r6, r1
  FFF65D9C  058FF0FE          bsr.a   sub_FFF54E2B  ; XREF OUT: 0xFFF54E2B:sub_FFF54E2B
  FFF65DA0  A171              mov.l   r1, 10h[r7]
  FFF65DA2  2E1D              bra.b   loc_FFF65DBF  ; XREF OUT: 0xFFF65DBF:loc_FFF65DBF
loc_FFF65DA4:
  ; XREF IN: 0xFFF65D80(Code_Near_Jump)
  FFF65DA4  717108            add     #8, r7, r1
  FFF65DA7  6643              mov.l   #4, r3
  FFF65DA9  7542FF            mov.l   #-1, r2
  FFF65DAC  7F88              sstr.b
  FFF65DAE  71710C            add     #0Ch, r7, r1
  FFF65DB1  6643              mov.l   #4, r3
  FFF65DB3  7542FF            mov.l   #-1, r2
  FFF65DB6  7F88              sstr.b
  FFF65DB8  F97204FFFFFF7F    mov.l   #7FFFFFFFh, 10h[r7]
loc_FFF65DBF:
  ; XREF IN: 0xFFF65DA2(Code_Near_Jump)
  FFF65DBF  71721C            add     #1Ch, r7, r2
  FFF65DC2  717114            add     #14h, r7, r1
  FFF65DC5  39B9FD            bsr.w   sub_FFF65B7E  ; XREF OUT: 0xFFF65B7E:sub_FFF65B7E
  FFF65DC8  717124            add     #24h, r7, r1 ; '$'
  FFF65DCB  6643              mov.l   #4, r3
  FFF65DCD  7542FF            mov.l   #-1, r2
  FFF65DD0  7F88              sstr.b
  FFF65DD2  717128            add     #28h, r7, r1 ; '('
  FFF65DD5  6643              mov.l   #4, r3
  FFF65DD7  7542FF            mov.l   #-1, r2
  FFF65DDA  7F88              sstr.b
  FFF65DDC  F9720BFFFFFF7F    mov.l   #7FFFFFFFh, 2Ch[r7]
  FFF65DE3  3F6702            rtsd    #8, r6-r7
