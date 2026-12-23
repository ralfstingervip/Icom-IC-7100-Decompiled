; ============================================================================
; Function: sub_FFF4D2B3
; Address:  0xFFF4D2B3 - 0xFFF4D361 (size=174 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF50E18 (sub_FFF50D34) [Code_Near_Jump]
;   <- 0xFFF53743 (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF538C0 (sub_FFF537EE) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF57275 (sub_FFF57275) [Code_Near_Call]
;   -> 0xFFF57583 (sub_FFF57583) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57ACD (sub_FFF57ACD) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF57A58 (sub_FFF57A58) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D26C (sub_FFF4D26C) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF5A839 (sub_FFF5A839) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
; ============================================================================

sub_FFF4D2B3:
  ; XREF IN: 0xFFF50E18(Code_Near_Jump), 0xFFF53743(Code_Near_Call), 0xFFF538C0(Code_Near_Call)
  FFF4D2B3  6E69              pushm   r6-r9
  FFF4D2B5  6080              sub     #8, sp
  FFF4D2B7  EF17              mov.l   r1, r7
  FFF4D2B9  EF29              mov.l   r2, r9
  FFF4D2BB  5B38              movu.b  r3, r8
  FFF4D2BD  05B89F00          bsr.a   sub_FFF57275  ; XREF OUT: 0xFFF57275:sub_FFF57275
  FFF4D2C1  6101              cmp     #0, r1
  FFF4D2C3  3B9B00            bne.w   loc_FFF4D35E  ; XREF OUT: 0xFFF4D35E:loc_FFF4D35E
  FFF4D2C6  EF01              mov.l   sp, r1
  FFF4D2C8  6682              mov.l   #8, r2
  FFF4D2CA  05B9A200          bsr.a   sub_FFF57583  ; XREF OUT: 0xFFF57583:sub_FFF57583
  FFF4D2CE  0537A100          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4D2D2  6606              mov.l   #0, r6
  FFF4D2D4  6161              cmp     #6, r1
  FFF4D2D6  2113              bne.b   loc_FFF4D2E9  ; XREF OUT: 0xFFF4D2E9:loc_FFF4D2E9
  FFF4D2D8  5805              movu.b  8+var_8[sp], r5
  FFF4D2DA  75552F            cmp     #2Fh, r5 ; '/'
  FFF4D2DD  2031              beq.b   loc_FFF4D30E  ; XREF OUT: 0xFFF4D30E:loc_FFF4D30E
  FFF4D2DF  EF02              mov.l   sp, r2
  FFF4D2E1  EF01              mov.l   sp, r1
  FFF4D2E3  05EAA700          bsr.a   sub_FFF57ACD  ; XREF OUT: 0xFFF57ACD:sub_FFF57ACD
  FFF4D2E7  2E0C              bra.b   loc_FFF4D2F3  ; XREF OUT: 0xFFF4D2F3:loc_FFF4D2F3
loc_FFF4D2E9:
  ; XREF IN: 0xFFF4D2D6(Code_Near_Jump)
  FFF4D2E9  6131              cmp     #3, r1
  FFF4D2EB  10                beq.s   loc_FFF4D2F3  ; XREF OUT: 0xFFF4D2F3:loc_FFF4D2F3
  FFF4D2EC  6141              cmp     #4, r1
  FFF4D2EE  15                beq.s   loc_FFF4D2F3  ; XREF OUT: 0xFFF4D2F3:loc_FFF4D2F3
  FFF4D2EF  6151              cmp     #5, r1
  FFF4D2F1  213D              bne.b   loc_FFF4D32E  ; XREF OUT: 0xFFF4D32E:loc_FFF4D32E
loc_FFF4D2F3:
  ; XREF IN: 0xFFF4D2E7(Code_Near_Jump), 0xFFF4D2EB(Code_Near_Jump), 0xFFF4D2EE(Code_Near_Jump)
  FFF4D2F3  5805              movu.b  8+var_8[sp], r5
  FFF4D2F5  75552F            cmp     #2Fh, r5 ; '/'
  FFF4D2F8  2016              beq.b   loc_FFF4D30E  ; XREF OUT: 0xFFF4D30E:loc_FFF4D30E
  FFF4D2FA  6128              cmp     #2, r8
  FFF4D2FC  2132              bne.b   loc_FFF4D32E  ; XREF OUT: 0xFFF4D32E:loc_FFF4D32E
  FFF4D2FE  EF01              mov.l   sp, r1
  FFF4D300  6683              mov.l   #8, r3
  FFF4D302  EF72              mov.l   r7, r2
  FFF4D304  05F7E202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4D308  6101              cmp     #0, r1
  FFF4D30A  2022              beq.b   loc_FFF4D32C  ; XREF OUT: 0xFFF4D32C:loc_FFF4D32C
  FFF4D30C  2E22              bra.b   loc_FFF4D32E  ; XREF OUT: 0xFFF4D32E:loc_FFF4D32E
loc_FFF4D30E:
  ; XREF IN: 0xFFF4D2DD(Code_Near_Jump), 0xFFF4D2F8(Code_Near_Jump)
  FFF4D30E  6118              cmp     #1, r8
  FFF4D310  211E              bne.b   loc_FFF4D32E  ; XREF OUT: 0xFFF4D32E:loc_FFF4D32E
  FFF4D312  B1FA              movu.b  7[r7], r2
  FFF4D314  B189              movu.b  8+var_1[sp], r1
  FFF4D316  0542A700          bsr.a   sub_FFF57A58  ; XREF OUT: 0xFFF57A58:sub_FFF57A58
  FFF4D31A  6101              cmp     #0, r1
  FFF4D31C  2012              beq.b   loc_FFF4D32E  ; XREF OUT: 0xFFF4D32E:loc_FFF4D32E
  FFF4D31E  EF72              mov.l   r7, r2
  FFF4D320  710101            add     #8+var_7, sp, r1
  FFF4D323  6663              mov.l   #6, r3
  FFF4D325  05D6E202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4D329  6101              cmp     #0, r1
  FFF4D32B  1B                bne.s   loc_FFF4D32E  ; XREF OUT: 0xFFF4D32E:loc_FFF4D32E
loc_FFF4D32C:
  ; XREF IN: 0xFFF4D30A(Code_Near_Jump)
  FFF4D32C  6616              mov.l   #1, r6
loc_FFF4D32E:
  ; XREF IN: 0xFFF4D2F1(Code_Near_Jump), 0xFFF4D2FC(Code_Near_Jump), 0xFFF4D30C(Code_Near_Jump), 0xFFF4D310(Code_Near_Jump), 0xFFF4D31C(Code_Near_Jump), 0xFFF4D32B(Code_Near_Jump)
  FFF4D32E  6106              cmp     #0, r6
  FFF4D330  202E              beq.b   loc_FFF4D35E  ; XREF OUT: 0xFFF4D35E:loc_FFF4D35E
  FFF4D332  05F9D400          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4D336  EF16              mov.l   r1, r6
  FFF4D338  EF81              mov.l   r8, r1
  FFF4D33A  39AFFE            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4D33D  5F91              movu.w  r9, r1
  FFF4D33F  EF82              mov.l   r8, r2
  FFF4D341  392BFF            bsr.w   sub_FFF4D26C  ; XREF OUT: 0xFFF4D26C:sub_FFF4D26C
  FFF4D344  394BFF            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4D347  EF61              mov.l   r6, r1
  FFF4D349  05F0D400          bsr.a   sub_FFF5A839  ; XREF OUT: 0xFFF5A839:sub_FFF5A839
  FFF4D34D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4D353  5A45B105          movu.b  5B1h[r4], r5
  FFF4D357  6105              cmp     #0, r5
  FFF4D359  15                beq.s   loc_FFF4D35E  ; XREF OUT: 0xFFF4D35E:loc_FFF4D35E
  FFF4D35A  05901CFF          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
loc_FFF4D35E:
  ; XREF IN: 0xFFF4D2C3(Code_Near_Jump), 0xFFF4D330(Code_Near_Jump), 0xFFF4D359(Code_Near_Jump)
  FFF4D35E  3F6906            rtsd    #18h, r6-r9
