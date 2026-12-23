; ============================================================================
; Function: sub_FFF160AD
; Address:  0xFFF160AD - 0xFFF1610E (size=97 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15B0E (sub_FFF158E9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1604D (sub_FFF1604D) [Code_Near_Call]
;   -> 0xFFF15F59 (sub_FFF15F59) [Code_Near_Call]
; ============================================================================

sub_FFF160AD:
  ; XREF IN: 0xFFF15B0E(Code_Near_Call)
  FFF160AD  7EA6              push.l  r6
  FFF160AF  6040              sub     #4, sp
  FFF160B1  FB62E0050000      mov.l   #byte_5E0, r6  ; XREF OUT: 0x000005E0:byte_5E0
  FFF160B7  B16C              movu.b  5[r6], r4
  FFF160B9  EC63              mov.l   [r6], r3
  FFF160BB  B265              movu.b  8[r6], r5
  FFF160BD  6611              mov.l   #1, r1
  FFF160BF  4B34              add     r3, r4
  FFF160C1  6105              cmp     #0, r5
  FFF160C3  2124              bne.b   loc_FFF160E7  ; XREF OUT: 0xFFF160E7:loc_FFF160E7
  FFF160C5  5845              movu.b  [r4], r5
  FFF160C7  755581            cmp     #-7Fh, r5
  FFF160CA  2141              bne.b   loc_FFF1610B  ; XREF OUT: 0xFFF1610B:loc_FFF1610B
  FFF160CC  B04D              movu.b  1[r4], r5
  FFF160CE  755540            cmp     #40h, r5 ; '@'
  FFF160D1  213A              bne.b   loc_FFF1610B  ; XREF OUT: 0xFFF1610B:loc_FFF1610B
  FFF160D3  6601              mov.l   #0, r1
  FFF160D5  3978FF            bsr.w   sub_FFF1604D  ; XREF OUT: 0xFFF1604D:sub_FFF1604D
  FFF160D8  F80420            mov.b   #20h, 4+var_4[sp] ; ' '
  FFF160DB  EF01              mov.l   sp, r1
  FFF160DD  6602              mov.l   #0, r2
  FFF160DF  397AFE            bsr.w   sub_FFF15F59  ; XREF OUT: 0xFFF15F59:sub_FFF15F59
  FFF160E2  3C6801            mov.b   #1, 8[r6]
  FFF160E5  2E24              bra.b   loc_FFF16109  ; XREF OUT: 0xFFF16109:loc_FFF16109
loc_FFF160E7:
  ; XREF IN: 0xFFF160C3(Code_Near_Jump)
  FFF160E7  6115              cmp     #1, r5
  FFF160E9  2122              bne.b   loc_FFF1610B  ; XREF OUT: 0xFFF1610B:loc_FFF1610B
  FFF160EB  496304            add     4[r6], r3
  FFF160EE  FD3C34            movu.b  [-r3], r4
  FFF160F1  755420            cmp     #20h, r4 ; ' '
  FFF160F4  2117              bne.b   loc_FFF1610B  ; XREF OUT: 0xFFF1610B:loc_FFF1610B
  FFF160F6  6601              mov.l   #0, r1
  FFF160F8  3955FF            bsr.w   sub_FFF1604D  ; XREF OUT: 0xFFF1604D:sub_FFF1604D
  FFF160FB  F8094081          mov.w   #-7EC0h, 4+var_4[sp]
  FFF160FF  EF01              mov.l   sp, r1
  FFF16101  6612              mov.l   #1, r2
  FFF16103  3956FE            bsr.w   sub_FFF15F59  ; XREF OUT: 0xFFF15F59:sub_FFF15F59
  FFF16106  3C6800            mov.b   #0, 8[r6]
loc_FFF16109:
  ; XREF IN: 0xFFF160E5(Code_Near_Jump)
  FFF16109  6601              mov.l   #0, r1
loc_FFF1610B:
  ; XREF IN: 0xFFF160CA(Code_Near_Jump), 0xFFF160D1(Code_Near_Jump), 0xFFF160E9(Code_Near_Jump), 0xFFF160F4(Code_Near_Jump)
  FFF1610B  3F6602            rtsd    #8, r6-r6
