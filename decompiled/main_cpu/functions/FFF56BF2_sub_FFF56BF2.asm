; ============================================================================
; Function: sub_FFF56BF2
; Address:  0xFFF56BF2 - 0xFFF56CAC (size=186 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF34730 (sub_FFF3470C) [Code_Near_Call]
;   <- 0xFFF56BD7 (sub_FFF56BCE) [Code_Near_Jump]
;   <- 0xFFF56BE2 (sub_FFF56BD9) [Code_Near_Jump]
;   <- 0xFFF56BF0 (sub_FFF56BE5) [Code_Near_Jump]
; Callees (10):
;   -> 0xFFF56BA0 (sub_FFF56BA0) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF56DBE (sub_FFF56DBE) [Code_Near_Call]
;   -> 0xFFF56F61 (sub_FFF56F61) [Code_Near_Call]
;   -> 0xFFF56F83 (sub_FFF56F83) [Code_Near_Call]
;   -> 0xFFF56F0B (sub_FFF56F0B) [Code_Near_Call]
;   -> 0xFFF56F36 (sub_FFF56F36) [Code_Near_Call]
;   -> 0xFFF56CE8 (sub_FFF56CE8) [Code_Near_Call]
;   -> 0xFFF56CAC (sub_FFF56CAC) [Code_Near_Call]
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EF3C: '        '
; ============================================================================

sub_FFF56BF2:
  ; XREF IN: 0xFFF34730(Code_Near_Call)
  FFF56BF2  FB42C5420000      mov.l   #byte_42C5, r4  ; XREF OUT: 0x000042C5:byte_42C5
  FFF56BF8  5B15              movu.b  r1, r5
  FFF56BFA  FEC541            movu.b  [r5, r4], r1
  FFF56BFD  2E7A              bra.b   loc_FFF56C77  ; XREF OUT: 0xFFF56C77:loc_FFF56C77
loc_FFF56BFF:
  ; XREF IN: 0xFFF56BD7(Code_Near_Jump), 0xFFF56BF0(Code_Near_Jump)
  FFF56BFF  6E69              pushm   r6-r9
  FFF56C01  7100E8            add     #-18h, sp, sp
  FFF56C04  5B17              movu.b  r1, r7
  FFF56C06  EF01              mov.l   sp, r1
  FFF56C08  EF72              mov.l   r7, r2
  FFF56C0A  3996FF            bsr.w   sub_FFF56BA0  ; XREF OUT: 0xFFF56BA0:sub_FFF56BA0
  FFF56C0D  EF19              mov.l   r1, r9
  FFF56C0F  FB223CEFF9FF      mov.l   #asc_FFF9EF3C, r2; "        "  ; XREF OUT: 0xFFF9EF3C:asc_FFF9EF3C
  FFF56C15  EF01              mov.l   sp, r1
  FFF56C17  6683              mov.l   #8, r3
  FFF56C19  05E24902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF56C1D  6616              mov.l   #1, r6
  FFF56C1F  6101              cmp     #0, r1
  FFF56C21  2051              beq.b   loc_FFF56C72  ; XREF OUT: 0xFFF56C72:loc_FFF56C72
  FFF56C23  EF71              mov.l   r7, r1
  FFF56C25  399901            bsr.w   sub_FFF56DBE  ; XREF OUT: 0xFFF56DBE:sub_FFF56DBE
  FFF56C28  EF16              mov.l   r1, r6
  FFF56C2A  6109              cmp     #0, r9
  FFF56C2C  1B                bne.s   loc_FFF56C2F  ; XREF OUT: 0xFFF56C2F:loc_FFF56C2F
  FFF56C2D  6026              sub     #2, r6
loc_FFF56C2F:
  ; XREF IN: 0xFFF56C2C(Code_Near_Jump)
  FFF56C2F  5B61              movu.b  r6, r1
  FFF56C31  393003            bsr.w   sub_FFF56F61  ; XREF OUT: 0xFFF56F61:sub_FFF56F61
  FFF56C34  EF18              mov.l   r1, r8
  FFF56C36  5B61              movu.b  r6, r1
  FFF56C38  394B03            bsr.w   sub_FFF56F83  ; XREF OUT: 0xFFF56F83:sub_FFF56F83
  FFF56C3B  EF17              mov.l   r1, r7
  FFF56C3D  710108            add     #28h+var_20, sp, r1
  FFF56C40  5B62              movu.b  r6, r2
  FFF56C42  39C902            bsr.w   sub_FFF56F0B  ; XREF OUT: 0xFFF56F0B:sub_FFF56F0B
  FFF56C45  710110            add     #28h+var_18, sp, r1
  FFF56C48  5B62              movu.b  r6, r2
  FFF56C4A  39EC02            bsr.w   sub_FFF56F36  ; XREF OUT: 0xFFF56F36:sub_FFF56F36
  FFF56C4D  6040              sub     #4, sp
  FFF56C4F  FB52C4420000      mov.l   #byte_42C4, r5  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56C55  5D5439            movu.w  72h[r5], r4
  FFF56C58  3C0301            mov.b   #1, 2Ch+var_29[sp]
  FFF56C5B  C70802            mov.b   r8, 2Ch+var_2A[sp]
  FFF56C5E  800F              mov.b   r7, 2Ch+var_2B[sp]
  FFF56C60  C309              mov.b   r9, 2Ch+var_2C[sp]
  FFF56C62  710314            add     #2Ch+var_18, sp, r3
  FFF56C65  71020C            add     #2Ch+var_20, sp, r2
  FFF56C68  710104            add     #2Ch+var_28, sp, r1
  FFF56C6B  397D00            bsr.w   sub_FFF56CE8  ; XREF OUT: 0xFFF56CE8:sub_FFF56CE8
  FFF56C6E  6240              add     #4, sp
  FFF56C70  6606              mov.l   #0, r6
loc_FFF56C72:
  ; XREF IN: 0xFFF56C21(Code_Near_Jump)
  FFF56C72  EF61              mov.l   r6, r1
  FFF56C74  3F690A            rtsd    #28h, r6-r9 ; '('
loc_FFF56C77:
  ; XREF IN: 0xFFF56BE2(Code_Near_Jump), 0xFFF56BFD(Code_Near_Jump)
  FFF56C77  7EA6              push.l  r6
  FFF56C79  6080              sub     #8, sp
  FFF56C7B  EF12              mov.l   r1, r2
  FFF56C7D  EF01              mov.l   sp, r1
  FFF56C7F  5B22              movu.b  r2, r2
  FFF56C81  391FFF            bsr.w   sub_FFF56BA0  ; XREF OUT: 0xFFF56BA0:sub_FFF56BA0
  FFF56C84  FB223CEFF9FF      mov.l   #asc_FFF9EF3C, r2; "        "  ; XREF OUT: 0xFFF9EF3C:asc_FFF9EF3C
  FFF56C8A  EF01              mov.l   sp, r1
  FFF56C8C  6683              mov.l   #8, r3
  FFF56C8E  056D4902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF56C92  6616              mov.l   #1, r6
  FFF56C94  6101              cmp     #0, r1
  FFF56C96  2011              beq.b   loc_FFF56CA7  ; XREF OUT: 0xFFF56CA7:loc_FFF56CA7
  FFF56C98  EF01              mov.l   sp, r1
  FFF56C9A  6612              mov.l   #1, r2
  FFF56C9C  391000            bsr.w   sub_FFF56CAC  ; XREF OUT: 0xFFF56CAC:sub_FFF56CAC
  FFF56C9F  6601              mov.l   #0, r1
  FFF56CA1  05C7D8FB          bsr.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
  FFF56CA5  6606              mov.l   #0, r6
loc_FFF56CA7:
  ; XREF IN: 0xFFF56C96(Code_Near_Jump)
  FFF56CA7  EF61              mov.l   r6, r1
  FFF56CA9  3F6603            rtsd    #0Ch, r6-r6
