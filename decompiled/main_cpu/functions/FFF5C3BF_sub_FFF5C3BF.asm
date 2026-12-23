; ============================================================================
; Function: sub_FFF5C3BF
; Address:  0xFFF5C3BF - 0xFFF5C47A (size=187 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5BE8E (sub_FFF5BCDC) [Code_Near_Call]
;   <- 0xFFF5BFBD (sub_FFF5BFA4) [Code_Near_Call]
;   <- 0xFFF5C581 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF5C0C6 (sub_FFF5C0C6) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF5C2E7 (sub_FFF5C2E7) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5C34E (sub_FFF5C34E) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CDFF: 'NENWSESW'
; ============================================================================

sub_FFF5C3BF:
  ; XREF IN: 0xFFF5BE8E(Code_Near_Call), 0xFFF5BFBD(Code_Near_Call), 0xFFF5C581(Code_Near_Call)
  FFF5C3BF  6E68              pushm   r6-r8
  FFF5C3C1  7100EC            add     #-14h, sp, sp
  FFF5C3C4  FB3260D10000      mov.l   #byte_D160, r3  ; XREF OUT: 0x0000D160:byte_D160
  FFF5C3CA  5B11              movu.b  r1, r1
  FFF5C3CC  FEC135            movu.b  [r1, r3], r5
  FFF5C3CF  5B24              movu.b  r2, r4
  FFF5C3D1  FBF2FCD00000      mov.l   #byte_D0FC, r15  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5C3D7  4B54              add     r5, r4
  FFF5C3D9  FEC4F2            movu.b  [r4, r15], r2
  FFF5C3DC  FB629AFC0000      mov.l   #byte_FC9A, r6  ; XREF OUT: 0x0000FC9A:byte_FC9A
  FFF5C3E2  EF25              mov.l   r2, r5
  FFF5C3E4  6365              mul     #6, r5
  FFF5C3E6  FB12F2FE0000      mov.l   #byte_FEF2, r1  ; XREF OUT: 0x0000FEF2:byte_FEF2
  FFF5C3EC  4B56              add     r5, r6
  FFF5C3EE  39D8FC            bsr.w   sub_FFF5C0C6  ; XREF OUT: 0xFFF5C0C6:sub_FFF5C0C6
  FFF5C3F1  EF18              mov.l   r1, r8
  FFF5C3F3  EF17              mov.l   r1, r7
  FFF5C3F5  EF01              mov.l   sp, r1
  FFF5C3F7  EF62              mov.l   r6, r2
  FFF5C3F9  6633              mov.l   #3, r3
  FFF5C3FB  7F8F              smovf
  FFF5C3FD  710104            add     #14h+var_10, sp, r1
  FFF5C400  716203            add     #3, r6, r2
  FFF5C403  6633              mov.l   #3, r3
  FFF5C405  7F8F              smovf
  FFF5C407  6138              cmp     #3, r8
  FFF5C409  2B04              ble.b   loc_FFF5C40D  ; XREF OUT: 0xFFF5C40D:loc_FFF5C40D
  FFF5C40B  6607              mov.l   #0, r7
loc_FFF5C40D:
  ; XREF IN: 0xFFF5C409(Code_Near_Jump)
  FFF5C40D  FB42FFCDF9FF      mov.l   #aNenwsesw, r4; "NENWSESW"  ; XREF OUT: 0xFFF9CDFF:aNenwsesw
  FFF5C413  6C17              shll    #1, r7
  FFF5C415  4B74              add     r7, r4
  FFF5C417  C44003            mov.b   [r4], 14h+var_11[sp]
  FFF5C41A  C5400107          mov.b   1[r4], 14h+var_D[sp]
  FFF5C41E  05D998FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5C422  EF02              mov.l   sp, r2
  FFF5C424  710108            add     #14h+var_C, sp, r1
  FFF5C427  39C0FE            bsr.w   sub_FFF5C2E7  ; XREF OUT: 0xFFF5C2E7:sub_FFF5C2E7
  FFF5C42A  710208            add     #14h+var_C, sp, r2
  FFF5C42D  FB120BFF0000      mov.l   #byte_FF0B, r1  ; XREF OUT: 0x0000FF0B:byte_FF0B
  FFF5C433  6693              mov.l   #9, r3
  FFF5C435  05C6F101          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5C439  6101              cmp     #0, r1
  FFF5C43B  200F              beq.b   loc_FFF5C44A  ; XREF OUT: 0xFFF5C44A:loc_FFF5C44A
  FFF5C43D  FB120BFF0000      mov.l   #byte_FF0B, r1  ; XREF OUT: 0x0000FF0B:byte_FF0B
  FFF5C443  710208            add     #14h+var_C, sp, r2
  FFF5C446  6693              mov.l   #9, r3
  FFF5C448  7F8F              smovf
loc_FFF5C44A:
  ; XREF IN: 0xFFF5C43B(Code_Near_Jump)
  FFF5C44A  710204            add     #14h+var_10, sp, r2
  FFF5C44D  710108            add     #14h+var_C, sp, r1
  FFF5C450  39FEFE            bsr.w   sub_FFF5C34E  ; XREF OUT: 0xFFF5C34E:sub_FFF5C34E
  FFF5C453  710208            add     #14h+var_C, sp, r2
  FFF5C456  FB1214FF0000      mov.l   #byte_FF14, r1  ; XREF OUT: 0x0000FF14:byte_FF14
  FFF5C45C  66A3              mov.l   #0Ah, r3
  FFF5C45E  059DF101          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5C462  6101              cmp     #0, r1
  FFF5C464  200F              beq.b   loc_FFF5C473  ; XREF OUT: 0xFFF5C473:loc_FFF5C473
  FFF5C466  FB1214FF0000      mov.l   #byte_FF14, r1  ; XREF OUT: 0x0000FF14:byte_FF14
  FFF5C46C  710208            add     #14h+var_C, sp, r2
  FFF5C46F  66A3              mov.l   #0Ah, r3
  FFF5C471  7F8F              smovf
loc_FFF5C473:
  ; XREF IN: 0xFFF5C464(Code_Near_Jump)
  FFF5C473  05A198FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5C477  3F6808            rtsd    #20h, r6-r8
