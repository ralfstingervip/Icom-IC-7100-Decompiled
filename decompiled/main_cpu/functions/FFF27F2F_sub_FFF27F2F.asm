; ============================================================================
; Function: sub_FFF27F2F
; Address:  0xFFF27F2F - 0xFFF27FF7 (size=200 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9E8FE: 'KEY SPEED:'
;   0xFFF9E90D: 'CW PITCH: '
; ============================================================================

sub_FFF27F2F:
  ; XREF IN: 0xFFF84AC4(Data_Offset)
  FFF27F2F  6E67              pushm   r6-r7
  FFF27F31  6040              sub     #4, sp
  FFF27F33  FB62A2B20000      mov.l   #byte_B2A2, r6  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF27F39  EF61              mov.l   r6, r1
  FFF27F3B  FB22FEE8F9FF      mov.l   #aKeySpeed, r2; "KEY SPEED:"  ; XREF OUT: 0xFFF9E8FE:aKeySpeed
  FFF27F41  66A3              mov.l   #0Ah, r3
  FFF27F43  7F8F              smovf
  FFF27F45  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27F4B  B0FB              movu.b  3[r7], r3
  FFF27F4D  EF01              mov.l   sp, r1
  FFF27F4F  EF35              mov.l   r3, r5
  FFF27F51  75153C            mul     #3Ch, r5 ; '<'
  FFF27F54  FD7885F400        div     #0F4h, r5
  FFF27F59  5B54              movu.b  r5, r4
  FFF27F5B  EF35              mov.l   r3, r5
  FFF27F5D  6375              mul     #7, r5
  FFF27F5F  7255FF00          add     #0FFh, r5, r5
  FFF27F63  FB3E38C700        mov.l   #byte_C738, r3  ; XREF OUT: 0x0000C738:byte_C738
  FFF27F68  FC2753            divu    r5, r3
  FFF27F6B  5B35              movu.b  r3, r5
  FFF27F6D  FB3AB004          mov.l   #4B0h, r3
  FFF27F71  FC2353            div     r5, r3
  FFF27F74  FD74543C          min     #3Ch, r4 ; '<'
  FFF27F78  82E4              mov.b   r4, 0Ah[r6]
  FFF27F7A  5B32              movu.b  r3, r2
  FFF27F7C  05662AFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF27F80  6040              sub     #4, sp
  FFF27F82  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF27F86  71620B            add     #0Bh, r6, r2
  FFF27F89  710104            add     #8+var_4, sp, r1
  FFF27F8C  6634              mov.l   #3, r4
  FFF27F8E  6603              mov.l   #0, r3
  FFF27F90  39EED0            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27F93  6240              add     #4, sp
  FFF27F95  71610E            add     #0Eh, r6, r1
  FFF27F98  FB2209E9F9FF      mov.l   #aWpm, r2; "WPM"  ; XREF OUT: 0xFFF9E909:aWpm
  FFF27F9E  6633              mov.l   #3, r3
  FFF27FA0  7F8F              smovf
  FFF27FA2  716111            add     #11h, r6, r1
  FFF27FA5  FB220DE9F9FF      mov.l   #aCwPitch, r2; "CW PITCH: "  ; XREF OUT: 0xFFF9E90D:aCwPitch
  FFF27FAB  66A3              mov.l   #0Ah, r3
  FFF27FAD  7F8F              smovf
  FFF27FAF  754FFF            mov.l   #-1, r15
  FFF27FB2  B8F2              movu.w  4[r7], r2
  FFF27FB4  EF01              mov.l   sp, r1
  FFF27FB6  7225D4FE          add     #-12Ch, r2, r5
  FFF27FBA  FD748505          div     #5, r5
  FFF27FBE  4FF5              mul     r15, r5
  FFF27FC0  FD749578          divu    #78h, r5 ; 'x'
  FFF27FC4  5B55              movu.b  r5, r5
  FFF27FC6  75153C            mul     #3Ch, r5 ; '<'
  FFF27FC9  FC23F5            div     r15, r5
  FFF27FCC  86ED              mov.b   r5, 1Bh[r6]
  FFF27FCE  05142AFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF27FD2  6040              sub     #4, sp
  FFF27FD4  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF27FD8  71621C            add     #1Ch, r6, r2
  FFF27FDB  710104            add     #8+var_4, sp, r1
  FFF27FDE  6634              mov.l   #3, r4
  FFF27FE0  6603              mov.l   #0, r3
  FFF27FE2  399CD0            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27FE5  6240              add     #4, sp
  FFF27FE7  71611F            add     #1Fh, r6, r1
  FFF27FEA  FB2218E9F9FF      mov.l   #aHz, r2; "Hz "  ; XREF OUT: 0xFFF9E918:aHz
  FFF27FF0  6633              mov.l   #3, r3
  FFF27FF2  7F8F              smovf
  FFF27FF4  3F6703            rtsd    #0Ch, r6-r7
