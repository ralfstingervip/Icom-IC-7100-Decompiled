; ============================================================================
; Function: sub_FFF4AE0A
; Address:  0xFFF4AE0A - 0xFFF4AE8A (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4AEF4 (sub_FFF4AEBE) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF54E2B (sub_FFF54E2B) [Code_Near_Call]
;   -> 0xFFF4A8FB (sub_FFF4A8FB) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF4AE0A:
  ; XREF IN: 0xFFF4AEF4(Code_Near_Call)
  FFF4AE0A  6E67              pushm   r6-r7
  FFF4AE0C  60C0              sub     #0Ch, sp
  FFF4AE0E  EF16              mov.l   r1, r6
  FFF4AE10  6611              mov.l   #1, r1
  FFF4AE12  0519A000          bsr.a   sub_FFF54E2B  ; XREF OUT: 0xFFF54E2B:sub_FFF54E2B
  FFF4AE16  EF15              mov.l   r1, r5
  FFF4AE18  716701            add     #1, r6, r7
  FFF4AE1B  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF4AE21  2061              beq.b   loc_FFF4AE82  ; XREF OUT: 0xFFF4AE82:loc_FFF4AE82
  FFF4AE23  6105              cmp     #0, r5
  FFF4AE25  280B              bge.b   loc_FFF4AE30  ; XREF OUT: 0xFFF4AE30:loc_FFF4AE30
  FFF4AE27  F8642D            mov.b   #2Dh, [r6] ; '-'
  FFF4AE2A  EF76              mov.l   r7, r6
  FFF4AE2C  6217              add     #1, r7
  FFF4AE2E  7E15              neg     r5
loc_FFF4AE30:
  ; XREF IN: 0xFFF4AE25(Code_Near_Jump)
  FFF4AE30  EF51              mov.l   r5, r1
  FFF4AE32  39C9FA            bsr.w   sub_FFF4A8FB  ; XREF OUT: 0xFFF4A8FB:sub_FFF4A8FB
  FFF4AE35  EF12              mov.l   r1, r2
  FFF4AE37  EF01              mov.l   sp, r1
  FFF4AE39  6643              mov.l   #4, r3
  FFF4AE3B  05CFFBFC          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF4AE3F  EF02              mov.l   sp, r2
  FFF4AE41  710104            add     #0Ch+var_8, sp, r1
  FFF4AE44  6643              mov.l   #4, r3
  FFF4AE46  058CFEFC          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF4AE4A  710204            add     #0Ch+var_8, sp, r2
  FFF4AE4D  712401            add     #1, r2, r4
  FFF4AE50  6613              mov.l   #1, r3
loc_FFF4AE52:
  ; XREF IN: 0xFFF4AE61(Code_Near_Jump)
  FFF4AE52  5845              movu.b  [r4], r5
  FFF4AE54  755530            cmp     #30h, r5 ; '0'
  FFF4AE57  210C              bne.b   loc_FFF4AE63  ; XREF OUT: 0xFFF4AE63:loc_FFF4AE63
  FFF4AE59  6213              add     #1, r3
  FFF4AE5B  5B33              movu.b  r3, r3
  FFF4AE5D  6214              add     #1, r4
  FFF4AE5F  6163              cmp     #6, r3
  FFF4AE61  29F1              blt.b   loc_FFF4AE52  ; XREF OUT: 0xFFF4AE52:loc_FFF4AE52
loc_FFF4AE63:
  ; XREF IN: 0xFFF4AE57(Code_Near_Jump), 0xFFF4AE74(Code_Near_Jump)
  FFF4AE63  6173              cmp     #7, r3
  FFF4AE65  2811              bge.b   loc_FFF4AE76  ; XREF OUT: 0xFFF4AE76:loc_FFF4AE76
  FFF4AE67  FEC325            movu.b  [r3, r2], r5
  FFF4AE6A  6213              add     #1, r3
  FFF4AE6C  C365              mov.b   r5, [r6]
  FFF4AE6E  EF76              mov.l   r7, r6
  FFF4AE70  5B33              movu.b  r3, r3
  FFF4AE72  6217              add     #1, r7
  FFF4AE74  2EEF              bra.b   loc_FFF4AE63  ; XREF OUT: 0xFFF4AE63:loc_FFF4AE63
loc_FFF4AE76:
  ; XREF IN: 0xFFF4AE65(Code_Near_Jump)
  FFF4AE76  F8642E            mov.b   #2Eh, [r6] ; '.'
  FFF4AE79  717601            add     #1, r7, r6
  FFF4AE7C  C1070B            mov.b   0Ch+var_1[sp], [r7]
  FFF4AE7F  716701            add     #1, r6, r7
loc_FFF4AE82:
  ; XREF IN: 0xFFF4AE21(Code_Near_Jump)
  FFF4AE82  F8642C            mov.b   #2Ch, [r6] ; ','
  FFF4AE85  EF71              mov.l   r7, r1
  FFF4AE87  3F6705            rtsd    #14h, r6-r7
