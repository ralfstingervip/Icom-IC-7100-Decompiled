; ============================================================================
; Function: sub_FFF0644B
; Address:  0xFFF0644B - 0xFFF06567 (size=284 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF065DE (sub_FFF06567) [Code_Near_Call]
; Callees (8):
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFF1272E (sub_FFF1272E) [Code_Near_Call]
;   -> 0xFFF024A2 (sub_FFF024A2) [Code_Near_Call]
;   -> 0xFFF1B5F8 (sub_FFF1B5F8) [Code_Near_Call]
;   -> 0xFFF1244D (sub_FFF1244D) [Code_Near_Call]
;   -> 0xFFF1374C (sub_FFF1374C) [Code_Near_Call]
;   -> 0xFFF137C6 (sub_FFF137C6) [Code_Near_Call]
;   -> 0xFFFFC134 (boot_delay_ms) [Code_Near_Call]
; ============================================================================

sub_FFF0644B:
  ; XREF IN: 0xFFF065DE(Code_Near_Call)
  FFF0644B  6E68              pushm   r6-r8
  FFF0644D  7100EC            add     #-14h, sp, sp
  FFF06450  5815              movu.b  [r1], r5
  FFF06452  EF48              mov.l   r4, r8
  FFF06454  A08C              mov.l   r4, 14h+var_8[sp]
  FFF06456  5F24              movu.w  r2, r4
  FFF06458  6606              mov.l   #0, r6
  FFF0645A  EF3F              mov.l   r3, r15
  FFF0645C  A083              mov.l   r3, 14h+var_C[sp]
  FFF0645E  A00A              mov.l   r2, 14h+var_10[sp]
  FFF06460  EF17              mov.l   r1, r7
  FFF06462  E301              mov.l   r1, 14h+var_14[sp]
  FFF06464  9084              mov.w   r4, 14h+var_10[sp]
  FFF06466  8406              mov.b   r6, 14h+var_4[sp]
  FFF06468  6105              cmp     #0, r5
  FFF0646A  2166              bne.b   loc_FFF064D0  ; XREF OUT: 0xFFF064D0:loc_FFF064D0
  FFF0646C  76040501          cmp     #105h, r4
  FFF06470  3BF200            bne.w   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
  FFF06473  717304            add     #4, r7, r3
  FFF06476  72720401          add     #104h, r7, r2
  FFF0647A  0A                bra.s   loc_FFF06484  ; XREF OUT: 0xFFF06484:loc_FFF06484
loc_FFF0647B:
  ; XREF IN: 0xFFF06486(Code_Near_Jump)
  FFF0647B  5CF5              movu.w  [r15], r5
  FFF0647D  FD3834            movu.b  [r3+], r4
  FFF06480  4B45              add     r4, r5
  FFF06482  D3F5              mov.w   r5, [r15]
loc_FFF06484:
  ; XREF IN: 0xFFF0647A(Code_Near_Jump)
  FFF06484  4723              cmp     r2, r3
  FFF06486  23F5              bltu.b  loc_FFF0647B  ; XREF OUT: 0xFFF0647B:loc_FFF0647B
  FFF06488  AA0B              mov.l   14h+arg_0[sp], r3
  FFF0648A  5832              movu.b  [r3], r2
  FFF0648C  6102              cmp     #0, r2
  FFF0648E  2020              beq.b   loc_FFF064AE  ; XREF OUT: 0xFFF064AE:loc_FFF064AE
  FFF06490  5CF4              movu.w  [r15], r4
  FFF06492  06C484            cmp     [r8].uw, r4
  FFF06495  200E              beq.b   loc_FFF064A3  ; XREF OUT: 0xFFF064A3:loc_FFF064A3
  FFF06497  7541FA            mov.l   #-6, r1
  FFF0649A  05E65D0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0649E  6636              mov.l   #3, r6
  FFF064A0  38C200            bra.w   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
loc_FFF064A3:
  ; XREF IN: 0xFFF06495(Code_Near_Jump)
  FFF064A3  7541FB            mov.l   #-5, r1
  FFF064A6  05DA5D0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF064AA  AA0B              mov.l   14h+arg_0[sp], r3
  FFF064AC  5832              movu.b  [r3], r2
loc_FFF064AE:
  ; XREF IN: 0xFFF0648E(Code_Near_Jump)
  FFF064AE  EF71              mov.l   r7, r1
  FFF064B0  057EC200          bsr.a   sub_FFF1272E  ; XREF OUT: 0xFFF1272E:sub_FFF1272E
  FFF064B4  6101              cmp     #0, r1
  FFF064B6  210E              bne.b   loc_FFF064C4  ; XREF OUT: 0xFFF064C4:loc_FFF064C4
  FFF064B8  7541FB            mov.l   #-5, r1
  FFF064BB  05C55D0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF064BF  6606              mov.l   #0, r6
  FFF064C1  38A100            bra.w   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
loc_FFF064C4:
  ; XREF IN: 0xFFF064B6(Code_Near_Jump)
  FFF064C4  7541FA            mov.l   #-6, r1
  FFF064C7  05B95D0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF064CB  6626              mov.l   #2, r6
  FFF064CD  389500            bra.w   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
loc_FFF064D0:
  ; XREF IN: 0xFFF0646A(Code_Near_Jump)
  FFF064D0  6115              cmp     #1, r5
  FFF064D2  211E              bne.b   loc_FFF064F0  ; XREF OUT: 0xFFF064F0:loc_FFF064F0
  FFF064D4  6144              cmp     #4, r4
  FFF064D6  3B8C00            bne.w   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
  FFF064D9  B07D              movu.b  1[r7], r5
  FFF064DB  AA0B              mov.l   14h+arg_0[sp], r3
  FFF064DD  6C85              shll    #8, r5
  FFF064DF  497502            add     2[r7], r5
  FFF064E2  D385              mov.w   r5, [r8]
  FFF064E4  F83401            mov.b   #1, [r3]
  FFF064E7  7541FB            mov.l   #-5, r1
  FFF064EA  05965D0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF064EE  2E74              bra.b   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
loc_FFF064F0:
  ; XREF IN: 0xFFF064D2(Code_Near_Jump)
  FFF064F0  61F5              cmp     #0Fh, r5
  FFF064F2  2170              bne.b   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
  FFF064F4  6134              cmp     #3, r4
  FFF064F6  216C              bne.b   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
  FFF064F8  B07D              movu.b  1[r7], r5
  FFF064FA  FB4E09C008        mov.l   #byte_8C009, r4  ; XREF OUT: 0x0008C009:byte_8C009
  FFF064FF  6105              cmp     #0, r5
  FFF06501  203C              beq.b   loc_FFF0653D  ; XREF OUT: 0xFFF0653D:loc_FFF0653D
  FFF06503  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF06509  F83400            mov.b   #0, [r3]
loc_FFF0650C:
  ; XREF IN: 0xFFF06511(Code_Near_Jump)
  FFF0650C  5835              movu.b  [r3], r5
  FFF0650E  755519            cmp     #19h, r5
  FFF06511  23FB              bltu.b  loc_FFF0650C  ; XREF OUT: 0xFFF0650C:loc_FFF0650C
  FFF06513  F14A20            bclr    #2, 20h[r4].b
  FFF06516  F83400            mov.b   #0, [r3]
loc_FFF06519:
  ; XREF IN: 0xFFF0651E(Code_Near_Jump)
  FFF06519  5835              movu.b  [r3], r5
  FFF0651B  755541            cmp     #41h, r5 ; 'A'
  FFF0651E  23FB              bltu.b  loc_FFF06519  ; XREF OUT: 0xFFF06519:loc_FFF06519
  FFF06520  6611              mov.l   #1, r1
  FFF06522  F14220            bset    #2, 20h[r4].b
  FFF06525  057DBFFF          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF06529  05CF5001          bsr.a   sub_FFF1B5F8  ; XREF OUT: 0xFFF1B5F8:sub_FFF1B5F8
  FFF0652D  0520BF00          bsr.a   sub_FFF1244D  ; XREF OUT: 0xFFF1244D:sub_FFF1244D
  FFF06531  051BD200          bsr.a   sub_FFF1374C  ; XREF OUT: 0xFFF1374C:sub_FFF1374C
  FFF06535  0591D200          bsr.a   sub_FFF137C6  ; XREF OUT: 0xFFF137C6:sub_FFF137C6
  FFF06539  6616              mov.l   #1, r6
  FFF0653B  2E27              bra.b   loc_FFF06562  ; XREF OUT: 0xFFF06562:loc_FFF06562
loc_FFF0653D:
  ; XREF IN: 0xFFF06501(Code_Near_Jump)
  FFF0653D  FB1AD007          mov.l   #7D0h, r1
  FFF06541  05F35B0F          bsr.a   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFF06545  7FB8              clrpsw  i
loc_FFF06547:
  ; XREF IN: 0xFFF0654C(Code_Near_Jump)
  FFF06547  FD6A05            mvfc    psw, r5
  FFF0654A  7D05              btst    #10h, r5
  FFF0654C  21FB              bne.b   loc_FFF06547  ; XREF OUT: 0xFFF06547:loc_FFF06547
  FFF0654E  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF06553  F859FFA5          mov.w   #-5A01h, [r5]
  FFF06557  F859FE5A          mov.w   #5AFEh, [r5]
  FFF0655B  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_FFF06560:
  ; XREF IN: 0xFFF06560(Code_Near_Jump)
  FFF06560  2E00              bra.b   loc_FFF06560  ; XREF OUT: 0xFFF06560:loc_FFF06560
loc_FFF06562:
  ; XREF IN: 0xFFF06470(Code_Near_Jump), 0xFFF064A0(Code_Near_Jump), 0xFFF064C1(Code_Near_Jump), 0xFFF064CD(Code_Near_Jump), 0xFFF064D6(Code_Near_Jump), 0xFFF064EE(Code_Near_Jump), 0xFFF064F2(Code_Near_Jump), 0xFFF064F6(Code_Near_Jump), ... (+1)
  FFF06562  EF61              mov.l   r6, r1
  FFF06564  3F6808            rtsd    #20h, r6-r8
