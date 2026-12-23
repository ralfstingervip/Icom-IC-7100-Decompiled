; ============================================================================
; Function: sub_FFF0EB84
; Address:  0xFFF0EB84 - 0xFFF0EBF4 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D7D (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF39AFE (sub_FFF39AFE) [Code_Near_Call]
;   -> 0xFFF0EA34 (sub_FFF0EA34) [Code_Near_Call]
; ============================================================================

sub_FFF0EB84:
  ; XREF IN: 0xFFF28D7D(Code_Near_Call)
  FFF0EB84  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0EB8A  59533F            movu.b  3Fh[r5], r3
  FFF0EB8D  FB22E48C0000      mov.l   #byte_8CE4, r2  ; XREF OUT: 0x00008CE4:byte_8CE4
  FFF0EB93  4423              cmp     [r2], r3
  FFF0EB95  2011              beq.b   loc_FFF0EBA6  ; XREF OUT: 0xFFF0EBA6:loc_FFF0EBA6
  FFF0EB97  FB525C86F8FF      mov.l   #unk_FFF8865C, r5  ; XREF OUT: 0xFFF8865C:unk_FFF8865C
  FFF0EB9D  FED351            movu.w  [r3, r5], r1
  FFF0EBA0  C323              mov.b   r3, [r2]
  FFF0EBA2  055CAF02          bsr.a   sub_FFF39AFE  ; XREF OUT: 0xFFF39AFE:sub_FFF39AFE
loc_FFF0EBA6:
  ; XREF IN: 0xFFF0EB95(Code_Near_Jump)
  FFF0EBA6  FB42E58C0000      mov.l   #byte_8CE5, r4  ; XREF OUT: 0x00008CE5:byte_8CE5
  FFF0EBAC  5845              movu.b  [r4], r5
  FFF0EBAE  6105              cmp     #0, r5
  FFF0EBB0  200D              beq.b   loc_FFF0EBBD  ; XREF OUT: 0xFFF0EBBD:loc_FFF0EBBD
  FFF0EBB2  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0EBB8  F056              bset    #6, [r5].b
  FFF0EBBA  F84400            mov.b   #0, [r4]
loc_FFF0EBBD:
  ; XREF IN: 0xFFF0EBB0(Code_Near_Jump)
  FFF0EBBD  3977FE            bsr.w   sub_FFF0EA34  ; XREF OUT: 0xFFF0EA34:sub_FFF0EA34
  FFF0EBC0  FB32018D0000      mov.l   #byte_8D01, r3  ; XREF OUT: 0x00008D01:byte_8D01
  FFF0EBC6  B03D              movu.b  1[r3], r5
  FFF0EBC8  6105              cmp     #0, r5
  FFF0EBCA  2029              beq.b   loc_FFF0EBF3  ; XREF OUT: 0xFFF0EBF3:loc_FFF0EBF3
  FFF0EBCC  B0B5              movu.b  2[r3], r5
  FFF0EBCE  6105              cmp     #0, r5
  FFF0EBD0  200E              beq.b   loc_FFF0EBDE  ; XREF OUT: 0xFFF0EBDE:loc_FFF0EBDE
  FFF0EBD2  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0EBD8  F055              bset    #5, [r5].b
  FFF0EBDA  3C3200            mov.b   #0, 2[r3]
  FFF0EBDD  02                rts
loc_FFF0EBDE:
  ; XREF IN: 0xFFF0EBD0(Code_Near_Jump)
  FFF0EBDE  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0EBE4  F455              btst    #5, [r5].b
  FFF0EBE6  210D              bne.b   loc_FFF0EBF3  ; XREF OUT: 0xFFF0EBF3:loc_FFF0EBF3
  FFF0EBE8  FB42D98C0000      mov.l   #byte_8CD9, r4  ; XREF OUT: 0x00008CD9:byte_8CD9
  FFF0EBEE  C043              mov.b   [r4], [r3]
  FFF0EBF0  3C3100            mov.b   #0, 1[r3]
loc_FFF0EBF3:
  ; XREF IN: 0xFFF0EBCA(Code_Near_Jump), 0xFFF0EBE6(Code_Near_Jump)
  FFF0EBF3  02                rts
