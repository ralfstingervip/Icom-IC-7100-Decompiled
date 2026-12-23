; ============================================================================
; Function: sub_FFF78E48
; Address:  0xFFF78E48 - 0xFFF78F1A (size=210 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF5FC82 (sub_FFF5FC53) [Code_Near_Call]
;   <- 0xFFF5FD54 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FDD8 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FDFA (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FEAD (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FECE (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF60D81 (sub_FFF60D7D) [Code_Near_Jump]
; Callees (8):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF78782 (sub_FFF78782) [Code_Near_Call]
;   -> 0xFFF7804D (sub_FFF7804D) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF78E48:
  ; XREF IN: 0xFFF5FC82(Code_Near_Call), 0xFFF5FD54(Code_Near_Call), 0xFFF5FDD8(Code_Near_Call), 0xFFF5FDFA(Code_Near_Call), 0xFFF5FEAD(Code_Near_Call), 0xFFF5FECE(Code_Near_Call), 0xFFF60D81(Code_Near_Jump)
  FFF78E48  6E69              pushm   r6-r9
  FFF78E4A  7100A0            add     #-60h, sp, sp
  FFF78E4D  E301              mov.l   r1, 60h+var_60[sp]
  FFF78E4F  EF27              mov.l   r2, r7
  FFF78E51  EC02              mov.l   60h+var_60[sp], r2
  FFF78E53  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF78E59  3E8100            mov.l   #0, 60h+var_1C[sp]
  FFF78E5C  710104            add     #60h+var_5C, sp, r1
  FFF78E5F  754337            mov.l   #37h, r3 ; '7'
  FFF78E62  EC59              mov.l   [r5], r9
  FFF78E64  05241700          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF78E68  711600            add     #0, r1, r6
  FFF78E6B  3BAA00            bne.w   loc_FFF78F15  ; XREF OUT: 0xFFF78F15:loc_FFF78F15
  FFF78E6E  710504            add     #60h+var_5C, sp, r5
  FFF78E71  E305              mov.l   r5, 60h+var_60[sp]
  FFF78E73  EC91              mov.l   [r9], r1
  FFF78E75  05C01600          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF78E79  6601              mov.l   #0, r1
  FFF78E7B  39EDF1            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF78E7E  71053C            add     #60h+var_24, sp, r5
  FFF78E81  7EA5              push.l  r5
  FFF78E83  710444            add     #64h+var_20, sp, r4
  FFF78E86  710348            add     #64h+var_1C, sp, r3
  FFF78E89  710104            add     #64h+var_60, sp, r1
  FFF78E8C  6622              mov.l   #2, r2
  FFF78E8E  39F4F8            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF78E91  6240              add     #4, sp
  FFF78E93  711600            add     #0, r1, r6
  FFF78E96  2171              bne.b   loc_FFF78F07  ; XREF OUT: 0xFFF78F07:loc_FFF78F07
  FFF78E98  AC04              mov.l   60h+var_20[sp], r4
  FFF78E9A  EF08              mov.l   sp, r8
  FFF78E9C  A8C5              mov.l   8[r4], r5
  FFF78E9E  6215              add     #1, r5
  FFF78EA0  A0C5              mov.l   r5, 8[r4]
  FFF78EA2  2E4F              bra.b   loc_FFF78EF1  ; XREF OUT: 0xFFF78EF1:loc_FFF78EF1
loc_FFF78EA4:
  ; XREF IN: 0xFFF78EF5(Code_Near_Jump)
  FFF78EA4  A915              mov.l   10h[r1], r5
  FFF78EA6  ED5F08            mov.l   20h[r5], r15
  FFF78EA9  7EA7              push.l  r7
  FFF78EAB  710560            add     #64h+var_4, sp, r5
  FFF78EAE  7EA5              push.l  r5
  FFF78EB0  AC0A              mov.l   68h+var_24[sp], r2
  FFF78EB2  EF83              mov.l   r8, r3
  FFF78EB4  710450            add     #68h+var_18, sp, r4
  FFF78EB7  7F1F              jsr     r15
  FFF78EB9  6280              add     #8, sp
  FFF78EBB  EF16              mov.l   r1, r6
  FFF78EBD  6121              cmp     #2, r1
  FFF78EBF  2138              bne.b   loc_FFF78EF7  ; XREF OUT: 0xFFF78EF7:loc_FFF78EF7
  FFF78EC1  AC04              mov.l   60h+var_20[sp], r4
  FFF78EC3  A8C5              mov.l   8[r4], r5
  FFF78EC5  6015              sub     #1, r5
  FFF78EC7  A0C5              mov.l   r5, 8[r4]
  FFF78EC9  AD89              mov.l   60h+var_4[sp], r1
  FFF78ECB  B81D              movu.w  2[r1], r5
  FFF78ECD  7C45              btst    #4, r5
  FFF78ECF  2013              beq.b   loc_FFF78EE2  ; XREF OUT: 0xFFF78EE2:loc_FFF78EE2
  FFF78ED1  AC04              mov.l   60h+var_20[sp], r4
  FFF78ED3  AB4D              mov.l   34h[r4], r5
  FFF78ED5  A38D              mov.l   r5, 60h+var_24[sp]
  FFF78ED7  AB5C              mov.l   34h[r5], r4
  FFF78ED9  A404              mov.l   r4, 60h+var_20[sp]
  FFF78EDB  A8C5              mov.l   8[r4], r5
  FFF78EDD  6215              add     #1, r5
  FFF78EDF  A0C5              mov.l   r5, 8[r4]
  FFF78EE1  09                bra.s   loc_FFF78EEA  ; XREF OUT: 0xFFF78EEA:loc_FFF78EEA
loc_FFF78EE2:
  ; XREF IN: 0xFFF78ECF(Code_Near_Jump)
  FFF78EE2  396BF1            bsr.w   sub_FFF7804D  ; XREF OUT: 0xFFF7804D:sub_FFF7804D
  FFF78EE5  A401              mov.l   r1, 60h+var_20[sp]
  FFF78EE7  3E0F00            mov.l   #0, 60h+var_24[sp]
loc_FFF78EEA:
  ; XREF IN: 0xFFF78EE1(Code_Near_Jump)
  FFF78EEA  AD89              mov.l   60h+var_4[sp], r1
  FFF78EEC  6622              mov.l   #2, r2
  FFF78EEE  393AE7            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF78EF1:
  ; XREF IN: 0xFFF78EA2(Code_Near_Jump)
  FFF78EF1  AC01              mov.l   60h+var_20[sp], r1
  FFF78EF3  6101              cmp     #0, r1
  FFF78EF5  21AF              bne.b   loc_FFF78EA4  ; XREF OUT: 0xFFF78EA4:loc_FFF78EA4
loc_FFF78EF7:
  ; XREF IN: 0xFFF78EBF(Code_Near_Jump)
  FFF78EF7  AC04              mov.l   60h+var_20[sp], r4
  FFF78EF9  6104              cmp     #0, r4
  FFF78EFB  1E                bne.s   loc_FFF78F01  ; XREF OUT: 0xFFF78F01:loc_FFF78F01
  FFF78EFC  FB6AFDB9          mov.l   #-4603h, r6
  FFF78F00  0F                bra.s   loc_FFF78F07  ; XREF OUT: 0xFFF78F07:loc_FFF78F07
loc_FFF78F01:
  ; XREF IN: 0xFFF78EFB(Code_Near_Jump)
  FFF78F01  A8C5              mov.l   8[r4], r5
  FFF78F03  6015              sub     #1, r5
  FFF78F05  A0C5              mov.l   r5, 8[r4]
loc_FFF78F07:
  ; XREF IN: 0xFFF78E96(Code_Near_Jump), 0xFFF78F00(Code_Near_Jump)
  FFF78F07  AC09              mov.l   60h+var_1C[sp], r1
  FFF78F09  6101              cmp     #0, r1
  FFF78F0B  14                beq.s   loc_FFF78F0F  ; XREF OUT: 0xFFF78F0F:loc_FFF78F0F
  FFF78F0C  398BDF            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
loc_FFF78F0F:
  ; XREF IN: 0xFFF78F0B(Code_Near_Jump)
  FFF78F0F  EC91              mov.l   [r9], r1
  FFF78F11  053A1600          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF78F15:
  ; XREF IN: 0xFFF78E6B(Code_Near_Jump)
  FFF78F15  EF61              mov.l   r6, r1
  FFF78F17  3F691C            rtsd    #70h, r6-r9
