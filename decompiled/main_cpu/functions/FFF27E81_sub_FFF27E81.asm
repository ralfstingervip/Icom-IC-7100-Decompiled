; ============================================================================
; Function: sub_FFF27E81
; Address:  0xFFF27E81 - 0xFFF27F2F (size=174 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9E8E4: 'MIC GAIN: '
;   0xFFF9E8F3: 'RF POWER: '
; ============================================================================

sub_FFF27E81:
  ; XREF IN: 0xFFF84AA8(Data_Offset)
  FFF27E81  6E67              pushm   r6-r7
  FFF27E83  6040              sub     #4, sp
  FFF27E85  FB62A2B20000      mov.l   #byte_B2A2, r6  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF27E8B  EF61              mov.l   r6, r1
  FFF27E8D  FB22E4E8F9FF      mov.l   #aMicGain, r2; "MIC GAIN: "  ; XREF OUT: 0xFFF9E8E4:aMicGain
  FFF27E93  66A3              mov.l   #0Ah, r3
  FFF27E95  7F8F              smovf
  FFF27E97  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27E9D  B0C4              movu.b  2[r4], r4
  FFF27E9F  754FFF            mov.l   #-1, r15
  FFF27EA2  EF45              mov.l   r4, r5
  FFF27EA4  75153C            mul     #3Ch, r5 ; '<'
  FFF27EA7  751464            mul     #64h, r4 ; 'd'
  FFF27EAA  FC23F5            div     r15, r5
  FFF27EAD  FC23F4            div     r15, r4
  FFF27EB0  82E5              mov.b   r5, 0Ah[r6]
  FFF27EB2  5B42              movu.b  r4, r2
  FFF27EB4  EF01              mov.l   sp, r1
  FFF27EB6  052C2BFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF27EBA  6040              sub     #4, sp
  FFF27EBC  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF27EC0  71620B            add     #0Bh, r6, r2
  FFF27EC3  710104            add     #8+var_4, sp, r1
  FFF27EC6  6634              mov.l   #3, r4
  FFF27EC8  6603              mov.l   #0, r3
  FFF27ECA  39B4D1            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27ECD  6240              add     #4, sp
  FFF27ECF  FB72EFE8F9FF      mov.l   #asc_FFF9E8EF, r7; "%  "  ; XREF OUT: 0xFFF9E8EF:asc_FFF9E8EF
  FFF27ED5  71610E            add     #0Eh, r6, r1
  FFF27ED8  EF72              mov.l   r7, r2
  FFF27EDA  6633              mov.l   #3, r3
  FFF27EDC  7F8F              smovf
  FFF27EDE  716111            add     #11h, r6, r1
  FFF27EE1  FB22F3E8F9FF      mov.l   #aRfPower_0, r2; "RF POWER: "  ; XREF OUT: 0xFFF9E8F3:aRfPower_0
  FFF27EE7  66A3              mov.l   #0Ah, r3
  FFF27EE9  7F8F              smovf
  FFF27EEB  FB52BCD50000      mov.l   #byte_D5BC, r5  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF27EF1  5855              movu.b  [r5], r5
  FFF27EF3  754FFF            mov.l   #-1, r15
  FFF27EF6  EF54              mov.l   r5, r4
  FFF27EF8  75143C            mul     #3Ch, r4 ; '<'
  FFF27EFB  751564            mul     #64h, r5 ; 'd'
  FFF27EFE  FC23F4            div     r15, r4
  FFF27F01  FC23F5            div     r15, r5
  FFF27F04  86EC              mov.b   r4, 1Bh[r6]
  FFF27F06  5B52              movu.b  r5, r2
  FFF27F08  EF01              mov.l   sp, r1
  FFF27F0A  05D82AFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF27F0E  6040              sub     #4, sp
  FFF27F10  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF27F14  71621C            add     #1Ch, r6, r2
  FFF27F17  710104            add     #8+var_4, sp, r1
  FFF27F1A  6634              mov.l   #3, r4
  FFF27F1C  6603              mov.l   #0, r3
  FFF27F1E  3960D1            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27F21  6240              add     #4, sp
  FFF27F23  71611F            add     #1Fh, r6, r1
  FFF27F26  EF72              mov.l   r7, r2
  FFF27F28  6633              mov.l   #3, r3
  FFF27F2A  7F8F              smovf
  FFF27F2C  3F6703            rtsd    #0Ch, r6-r7
