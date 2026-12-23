; ============================================================================
; Function: sub_FFF58694
; Address:  0xFFF58694 - 0xFFF5872F (size=155 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5863F (sub_FFF58636) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF58694:
  ; XREF IN: 0xFFF5863F(Code_Near_Call)
  FFF58694  6E6B              pushm   r6-r11
  FFF58696  7100F0            add     #-10h, sp, sp
  FFF58699  EF16              mov.l   r1, r6
  FFF5869B  05B80500          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF5869F  EF19              mov.l   r1, r9
  FFF586A1  6607              mov.l   #0, r7
  FFF586A3  710108            add     #10h+var_8, sp, r1
  FFF586A6  716201            add     #1, r6, r2
  FFF586A9  6663              mov.l   #6, r3
  FFF586AB  710B05            add     #10h+var_B, sp, r11
  FFF586AE  EF78              mov.l   r7, r8
  FFF586B0  7F8F              smovf
  FFF586B2  3C0E20            mov.b   #20h, 10h+var_2[sp] ; ' '
  FFF586B5  C560070F          mov.b   7[r6], 10h+var_1[sp]
  FFF586B9  710208            add     #10h+var_8, sp, r2
  FFF586BC  EF01              mov.l   sp, r1
  FFF586BE  054CF4FF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF586C2  B185              movu.b  10h+var_A[sp], r5
  FFF586C4  7A75              bclr    #7, r5
  FFF586C6  5B5A              movu.b  r5, r10
  FFF586C8  755A41            cmp     #41h, r10 ; 'A'
  FFF586CB  15                beq.s   loc_FFF586D0  ; XREF OUT: 0xFFF586D0:loc_FFF586D0
  FFF586CC  755A20            cmp     #20h, r10 ; ' '
  FFF586CF  1B                bne.s   loc_FFF586D2  ; XREF OUT: 0xFFF586D2:loc_FFF586D2
loc_FFF586D0:
  ; XREF IN: 0xFFF586CB(Code_Near_Jump)
  FFF586D0  6618              mov.l   #1, r8
loc_FFF586D2:
  ; XREF IN: 0xFFF586CF(Code_Near_Jump), 0xFFF5871F(Code_Near_Jump)
  FFF586D2  5F77              movu.w  r7, r7
  FFF586D4  4797              cmp     r9, r7
  FFF586D6  284B              bge.b   loc_FFF58721  ; XREF OUT: 0xFFF58721:loc_FFF58721
  FFF586D8  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
  FFF586DE  FBF280120000      mov.l   #byte_1280, r15  ; XREF OUT: 0x00001280:byte_1280
  FFF586E4  FED745            movu.w  [r7, r4], r5
  FFF586E7  ECF6              mov.l   [r15], r6
  FFF586E9  6375              mul     #7, r5
  FFF586EB  58B4              movu.b  [r11], r4
  FFF586ED  4B56              add     r5, r6
  FFF586EF  FC356405          xor     5[r6], r4
  FFF586F3  FD78C4C000        tst     #0C0h, r4
  FFF586F8  2125              bne.b   loc_FFF5871D  ; XREF OUT: 0xFFF5871D:loc_FFF5871D
  FFF586FA  6653              mov.l   #5, r3
  FFF586FC  EF01              mov.l   sp, r1
  FFF586FE  EF62              mov.l   r6, r2
  FFF58700  05FB2E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF58704  6101              cmp     #0, r1
  FFF58706  2117              bne.b   loc_FFF5871D  ; XREF OUT: 0xFFF5871D:loc_FFF5871D
  FFF58708  B1E5              movu.b  6[r6], r5
  FFF5870A  7A75              bclr    #7, r5
  FFF5870C  5B55              movu.b  r5, r5
  FFF5870E  475A              cmp     r5, r10
  FFF58710  2011              beq.b   loc_FFF58721  ; XREF OUT: 0xFFF58721:loc_FFF58721
  FFF58712  6108              cmp     #0, r8
  FFF58714  11                beq.s   loc_FFF5871D  ; XREF OUT: 0xFFF5871D:loc_FFF5871D
  FFF58715  755520            cmp     #20h, r5 ; ' '
  FFF58718  11                beq.s   loc_FFF58721  ; XREF OUT: 0xFFF58721:loc_FFF58721
  FFF58719  755541            cmp     #41h, r5 ; 'A'
  FFF5871C  15                beq.s   loc_FFF58721  ; XREF OUT: 0xFFF58721:loc_FFF58721
loc_FFF5871D:
  ; XREF IN: 0xFFF586F8(Code_Near_Jump), 0xFFF58706(Code_Near_Jump), 0xFFF58714(Code_Near_Jump)
  FFF5871D  6217              add     #1, r7
  FFF5871F  2EB3              bra.b   loc_FFF586D2  ; XREF OUT: 0xFFF586D2:loc_FFF586D2
loc_FFF58721:
  ; XREF IN: 0xFFF586D6(Code_Near_Jump), 0xFFF58710(Code_Near_Jump), 0xFFF58718(Code_Near_Jump), 0xFFF5871C(Code_Near_Jump)
  FFF58721  4797              cmp     r9, r7
  FFF58723  2907              blt.b   loc_FFF5872A  ; XREF OUT: 0xFFF5872A:loc_FFF5872A
  FFF58725  FB7EFFFF00        mov.l   #byte_FFFF, r7  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF5872A:
  ; XREF IN: 0xFFF58723(Code_Near_Jump)
  FFF5872A  EF71              mov.l   r7, r1
  FFF5872C  3F6B0A            rtsd    #28h, r6-r11
