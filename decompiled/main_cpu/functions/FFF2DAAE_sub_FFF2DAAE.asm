; ============================================================================
; Function: sub_FFF2DAAE
; Address:  0xFFF2DAAE - 0xFFF2DBDA (size=300 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF2D7B8 (sub_FFF2D83C) [Code_Near_Call]
;   <- 0xFFF2D817 (sub_FFF2D841) [Code_Near_Call]
;   <- 0xFFF5172C (sub_FFF51715) [Code_Near_Call]
;   <- 0xFFF51754 (sub_FFF5173F) [Code_Near_Call]
;   <- 0xFFF5179E (sub_FFF51787) [Code_Near_Call]
;   <- 0xFFF517C6 (sub_FFF517B1) [Code_Near_Call]
;   <- 0xFFF553F8 (sub_FFF553E1) [Code_Near_Call]
;   <- 0xFFF55420 (sub_FFF5540B) [Code_Near_Call]
;   <- 0xFFF5546B (sub_FFF55454) [Code_Near_Call]
;   <- 0xFFF55493 (sub_FFF5547E) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF56456 (sub_FFF56456) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
;   -> 0xFFF15698 (sub_FFF15698) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF5640D (sub_FFF5640D) [Code_Near_Call]
; ============================================================================

sub_FFF2DAAE:
  ; XREF IN: 0xFFF2D7B8(Code_Near_Call), 0xFFF2D817(Code_Near_Call), 0xFFF5172C(Code_Near_Call), 0xFFF51754(Code_Near_Call), 0xFFF5179E(Code_Near_Call), 0xFFF517C6(Code_Near_Call), 0xFFF553F8(Code_Near_Call), 0xFFF55420(Code_Near_Call), ... (+2)
  FFF2DAAE  6E6B              pushm   r6-r11
  FFF2DAB0  6080              sub     #8, sp
  FFF2DAB2  590524            movu.b  8+arg_0[sp], r5
  FFF2DAB5  EF4A              mov.l   r4, r10
  FFF2DAB7  EF38              mov.l   r3, r8
  FFF2DAB9  EF2B              mov.l   r2, r11
  FFF2DABB  5B17              movu.b  r1, r7
  FFF2DABD  6606              mov.l   #0, r6
  FFF2DABF  6105              cmp     #0, r5
  FFF2DAC1  3B9500            bne.w   loc_FFF2DB56  ; XREF OUT: 0xFFF2DB56:loc_FFF2DB56
  FFF2DAC4  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2DACA  59459A            movu.b  9Ah[r4], r5
  FFF2DACD  6633              mov.l   #3, r3
  FFF2DACF  6105              cmp     #0, r5
  FFF2DAD1  1B                bne.s   loc_FFF2DAD4  ; XREF OUT: 0xFFF2DAD4:loc_FFF2DAD4
  FFF2DAD2  6613              mov.l   #1, r3
loc_FFF2DAD4:
  ; XREF IN: 0xFFF2DAD1(Code_Near_Jump)
  FFF2DAD4  EF01              mov.l   sp, r1
  FFF2DAD6  EFB2              mov.l   r11, r2
  FFF2DAD8  057E8902          bsr.a   sub_FFF56456  ; XREF OUT: 0xFFF56456:sub_FFF56456
  FFF2DADC  6107              cmp     #0, r7
  FFF2DADE  200C              beq.b   loc_FFF2DAEA  ; XREF OUT: 0xFFF2DAEA:loc_FFF2DAEA
  FFF2DAE0  5805              movu.b  8+var_8[sp], r5
  FFF2DAE2  6616              mov.l   #1, r6
  FFF2DAE4  FD748564          div     #64h, r5 ; 'd'
  FFF2DAE8  C385              mov.b   r5, [r8]
loc_FFF2DAEA:
  ; XREF IN: 0xFFF2DADE(Code_Near_Jump)
  FFF2DAEA  5805              movu.b  8+var_8[sp], r5
  FFF2DAEC  66A3              mov.l   #0Ah, r3
  FFF2DAEE  EF54              mov.l   r5, r4
  FFF2DAF0  FD748464          div     #64h, r4 ; 'd'
  FFF2DAF4  751464            mul     #64h, r4 ; 'd'
  FFF2DAF7  4345              sub     r4, r5
  FFF2DAF9  FC2335            div     r3, r5
  FFF2DAFC  FE0685            mov.b   r5, [r6, r8]
  FFF2DAFF  5804              movu.b  8+var_8[sp], r4
  FFF2DB01  6216              add     #1, r6
  FFF2DB03  EF45              mov.l   r4, r5
  FFF2DB05  FC2335            div     r3, r5
  FFF2DB08  4F35              mul     r3, r5
  FFF2DB0A  5B66              movu.b  r6, r6
  FFF2DB0C  4354              sub     r5, r4
  FFF2DB0E  FE0684            mov.b   r4, [r6, r8]
  FFF2DB11  B009              movu.b  8+var_7[sp], r1
  FFF2DB13  6216              add     #1, r6
  FFF2DB15  05B4CEFE          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF2DB19  8101              mov.b   r1, 8+var_4[sp]
  FFF2DB1B  B081              movu.b  8+var_6[sp], r1
  FFF2DB1D  05ACCEFE          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF2DB21  8109              mov.b   r1, 8+var_3[sp]
  FFF2DB23  5B61              movu.b  r6, r1
  FFF2DB25  710204            add     #8+var_4, sp, r2
  FFF2DB28  4B81              add     r8, r1
  FFF2DB2A  6623              mov.l   #2, r3
  FFF2DB2C  0545CFFE          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF2DB30  B08D              movu.b  8+var_5[sp], r5
  FFF2DB32  755553            cmp     #53h, r5 ; 'S'
  FFF2DB35  200F              beq.b   loc_FFF2DB44  ; XREF OUT: 0xFFF2DB44:loc_FFF2DB44
  FFF2DB37  755545            cmp     #45h, r5 ; 'E'
  FFF2DB3A  2010              beq.b   loc_FFF2DB4A  ; XREF OUT: 0xFFF2DB4A:loc_FFF2DB4A
  FFF2DB3C  755557            cmp     #57h, r5 ; 'W'
  FFF2DB3F  2011              beq.b   loc_FFF2DB50  ; XREF OUT: 0xFFF2DB50:loc_FFF2DB50
  FFF2DB41  389300            bra.w   loc_FFF2DBD4  ; XREF OUT: 0xFFF2DBD4:loc_FFF2DBD4
loc_FFF2DB44:
  ; XREF IN: 0xFFF2DB35(Code_Near_Jump)
  FFF2DB44  F8A403            mov.b   #3, [r10]
  FFF2DB47  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF2DB4A:
  ; XREF IN: 0xFFF2DB3A(Code_Near_Jump)
  FFF2DB4A  F8A404            mov.b   #4, [r10]
  FFF2DB4D  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF2DB50:
  ; XREF IN: 0xFFF2DB3F(Code_Near_Jump)
  FFF2DB50  F8A405            mov.b   #5, [r10]
  FFF2DB53  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF2DB56:
  ; XREF IN: 0xFFF2DAC1(Code_Near_Jump)
  FFF2DB56  05427BFE          bsr.a   sub_FFF15698  ; XREF OUT: 0xFFF15698:sub_FFF15698
  FFF2DB5A  6639              mov.l   #3, r9
  FFF2DB5C  6101              cmp     #0, r1
  FFF2DB5E  1B                bne.s   loc_FFF2DB61  ; XREF OUT: 0xFFF2DB61:loc_FFF2DB61
  FFF2DB5F  6619              mov.l   #1, r9
loc_FFF2DB61:
  ; XREF IN: 0xFFF2DB5E(Code_Near_Jump)
  FFF2DB61  6107              cmp     #0, r7
  FFF2DB63  200C              beq.b   loc_FFF2DB6F  ; XREF OUT: 0xFFF2DB6F:loc_FFF2DB6F
  FFF2DB65  5885              movu.b  [r8], r5
  FFF2DB67  6616              mov.l   #1, r6
  FFF2DB69  751564            mul     #64h, r5 ; 'd'
  FFF2DB6C  C305              mov.b   r5, 8+var_8[sp]
  FFF2DB6E  0C                bra.s   loc_FFF2DB72  ; XREF OUT: 0xFFF2DB72:loc_FFF2DB72
loc_FFF2DB6F:
  ; XREF IN: 0xFFF2DB63(Code_Near_Jump)
  FFF2DB6F  F80400            mov.b   #0, 8+var_8[sp]
loc_FFF2DB72:
  ; XREF IN: 0xFFF2DB6E(Code_Near_Jump)
  FFF2DB72  FEC685            movu.b  [r6, r8], r5
  FFF2DB75  5804              movu.b  8+var_8[sp], r4
  FFF2DB77  63A5              mul     #0Ah, r5
  FFF2DB79  4B54              add     r5, r4
  FFF2DB7B  6216              add     #1, r6
  FFF2DB7D  C304              mov.b   r4, 8+var_8[sp]
  FFF2DB7F  5B66              movu.b  r6, r6
  FFF2DB81  FEC685            movu.b  [r6, r8], r5
  FFF2DB84  6216              add     #1, r6
  FFF2DB86  4B54              add     r5, r4
  FFF2DB88  5B62              movu.b  r6, r2
  FFF2DB8A  C304              mov.b   r4, 8+var_8[sp]
  FFF2DB8C  4B82              add     r8, r2
  FFF2DB8E  710104            add     #8+var_4, sp, r1
  FFF2DB91  6623              mov.l   #2, r3
  FFF2DB93  05C8CEFE          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2DB97  B101              movu.b  8+var_4[sp], r1
  FFF2DB99  05BFCDFE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF2DB9D  8009              mov.b   r1, 8+var_7[sp]
  FFF2DB9F  B109              movu.b  8+var_3[sp], r1
  FFF2DBA1  05B7CDFE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF2DBA5  8081              mov.b   r1, 8+var_6[sp]
  FFF2DBA7  58A5              movu.b  [r10], r5
  FFF2DBA9  6135              cmp     #3, r5
  FFF2DBAB  200C              beq.b   loc_FFF2DBB7  ; XREF OUT: 0xFFF2DBB7:loc_FFF2DBB7
  FFF2DBAD  6145              cmp     #4, r5
  FFF2DBAF  200D              beq.b   loc_FFF2DBBC  ; XREF OUT: 0xFFF2DBBC:loc_FFF2DBBC
  FFF2DBB1  6155              cmp     #5, r5
  FFF2DBB3  200D              beq.b   loc_FFF2DBC0  ; XREF OUT: 0xFFF2DBC0:loc_FFF2DBC0
  FFF2DBB5  2E0F              bra.b   loc_FFF2DBC4  ; XREF OUT: 0xFFF2DBC4:loc_FFF2DBC4
loc_FFF2DBB7:
  ; XREF IN: 0xFFF2DBAB(Code_Near_Jump)
  FFF2DBB7  3C0353            mov.b   #53h, 8+var_5[sp] ; 'S'
  FFF2DBBA  2E0D              bra.b   loc_FFF2DBC7  ; XREF OUT: 0xFFF2DBC7:loc_FFF2DBC7
loc_FFF2DBBC:
  ; XREF IN: 0xFFF2DBAF(Code_Near_Jump)
  FFF2DBBC  3C0345            mov.b   #45h, 8+var_5[sp] ; 'E'
  FFF2DBBF  08                bra.s   loc_FFF2DBC7  ; XREF OUT: 0xFFF2DBC7:loc_FFF2DBC7
loc_FFF2DBC0:
  ; XREF IN: 0xFFF2DBB3(Code_Near_Jump)
  FFF2DBC0  3C0357            mov.b   #57h, 8+var_5[sp] ; 'W'
  FFF2DBC3  0C                bra.s   loc_FFF2DBC7  ; XREF OUT: 0xFFF2DBC7:loc_FFF2DBC7
loc_FFF2DBC4:
  ; XREF IN: 0xFFF2DBB5(Code_Near_Jump)
  FFF2DBC4  3C034E            mov.b   #4Eh, 8+var_5[sp] ; 'N'
loc_FFF2DBC7:
  ; XREF IN: 0xFFF2DBBA(Code_Near_Jump), 0xFFF2DBBF(Code_Near_Jump), 0xFFF2DBC3(Code_Near_Jump)
  FFF2DBC7  EF02              mov.l   sp, r2
  FFF2DBC9  EFB1              mov.l   r11, r1
  FFF2DBCB  EF93              mov.l   r9, r3
  FFF2DBCD  05408802          bsr.a   sub_FFF5640D  ; XREF OUT: 0xFFF5640D:sub_FFF5640D
  FFF2DBD1  3F6B08            rtsd    #20h, r6-r11 ; ' '
loc_FFF2DBD4:
  ; XREF IN: 0xFFF2DB41(Code_Near_Jump)
  FFF2DBD4  F8A402            mov.b   #2, [r10]
  FFF2DBD7  3F6B08            rtsd    #20h, r6-r11
