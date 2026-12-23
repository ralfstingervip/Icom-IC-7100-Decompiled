; ============================================================================
; Function: sub_FFF10269
; Address:  0xFFF10269 - 0xFFF10309 (size=160 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F71C (sub_FFF0F487) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A563 (sub_FFF1A563) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF1A6AC (sub_FFF1A6AC) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF10269:
  ; XREF IN: 0xFFF0F71C(Code_Near_Call)
  FFF10269  6E67              pushm   r6-r7
  FFF1026B  6671              mov.l   #7, r1
  FFF1026D  39490B            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF10270  39490B            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10273  397B0B            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10276  6101              cmp     #0, r1
  FFF10278  3A8E00            beq.w   loc_FFF10306  ; XREF OUT: 0xFFF10306:loc_FFF10306
  FFF1027B  05BA1A00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1027F  6101              cmp     #0, r1
  FFF10281  10                beq.s   loc_FFF10289  ; XREF OUT: 0xFFF10289:loc_FFF10289
  FFF10282  05B91700          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF10286  3F6702            rtsd    #8, r6-r7
loc_FFF10289:
  ; XREF IN: 0xFFF10281(Code_Near_Jump)
  FFF10289  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1028F  B251              movu.b  8[r5], r1
  FFF10291  F55709            btst    #7, 9[r5].b
  FFF10294  FCDB22            scgeu.l r2
  FFF10297  64F1              and     #0Fh, r1
  FFF10299  05EEE1FF          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF1029D  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF102A3  B256              movu.b  8[r5], r6
  FFF102A5  EF17              mov.l   r1, r7
  FFF102A7  05BCA200          bsr.a   sub_FFF1A563  ; XREF OUT: 0xFFF1A563:sub_FFF1A563
  FFF102AB  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF102B1  6846              shlr    #4, r6
  FFF102B3  EF13              mov.l   r1, r3
  FFF102B5  F457              btst    #7, [r5].b
  FFF102B7  FCDB52            scgeu.l r5
  FFF102BA  6040              sub     #4, sp
  FFF102BC  C305              mov.b   r5, 4+var_4[sp]
  FFF102BE  EF75              mov.l   r7, r5
  FFF102C0  6335              mul     #3, r5
  FFF102C2  5B66              movu.b  r6, r6
  FFF102C4  FB1242C10000      mov.l   #byte_C142, r1  ; XREF OUT: 0x0000C142:byte_C142
  FFF102CA  4B65              add     r6, r5
  FFF102CC  4B51              add     r5, r1
  FFF102CE  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF102D4  5854              movu.b  [r5], r4
  FFF102D6  6602              mov.l   #0, r2
  FFF102D8  39B3FB            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF102DB  6240              add     #4, sp
  FFF102DD  6101              cmp     #0, r1
  FFF102DF  2024              beq.b   loc_FFF10303  ; XREF OUT: 0xFFF10303:loc_FFF10303
  FFF102E1  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF102E7  F453              btst    #3, [r5].b
  FFF102E9  11                beq.s   loc_FFF102F2  ; XREF OUT: 0xFFF102F2:loc_FFF102F2
  FFF102EA  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF102F0  F053              bset    #3, [r5].b
loc_FFF102F2:
  ; XREF IN: 0xFFF102E9(Code_Near_Jump)
  FFF102F2  05BAA300          bsr.a   sub_FFF1A6AC  ; XREF OUT: 0xFFF1A6AC:sub_FFF1A6AC
  FFF102F6  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF102FC  F056              bset    #6, [r5].b
  FFF102FE  F054              bset    #4, [r5].b
  FFF10300  3F6702            rtsd    #8, r6-r7
loc_FFF10303:
  ; XREF IN: 0xFFF102DF(Code_Near_Jump)
  FFF10303  39E2F0            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF10306:
  ; XREF IN: 0xFFF10278(Code_Near_Jump)
  FFF10306  3F6702            rtsd    #8, r6-r7
