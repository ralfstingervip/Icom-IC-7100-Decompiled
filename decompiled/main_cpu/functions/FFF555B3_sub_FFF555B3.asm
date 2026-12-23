; ============================================================================
; Function: sub_FFF555B3
; Address:  0xFFF555B3 - 0xFFF55657 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C3AE (sub_FFF2C2D2) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF2CD5F (sub_FFF2CD5F) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF555B3:
  ; XREF IN: 0xFFF2C3AE(Code_Near_Call)
  FFF555B3  6E6D              pushm   r6-r13
  FFF555B5  60C0              sub     #0Ch, sp
  FFF555B7  EF1B              mov.l   r1, r11
  FFF555B9  EF01              mov.l   sp, r1
  FFF555BB  EF2D              mov.l   r2, r13
  FFF555BD  EF3C              mov.l   r3, r12
  FFF555BF  051B40FE          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF555C3  FB72F6F10000      mov.l   #byte_F1F6, r7  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF555C9  5875              movu.b  [r7], r5
  FFF555CB  FBA2F3F10000      mov.l   #byte_F1F3, r10  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF555D1  755599            cmp     #-67h, r5
  FFF555D4  211F              bne.b   loc_FFF555F3  ; XREF OUT: 0xFFF555F3:loc_FFF555F3
  FFF555D6  B07D              movu.b  1[r7], r5
  FFF555D8  755599            cmp     #-67h, r5
  FFF555DB  2118              bne.b   loc_FFF555F3  ; XREF OUT: 0xFFF555F3:loc_FFF555F3
  FFF555DD  B0F5              movu.b  2[r7], r5
  FFF555DF  755599            cmp     #-67h, r5
  FFF555E2  2111              bne.b   loc_FFF555F3  ; XREF OUT: 0xFFF555F3:loc_FFF555F3
  FFF555E4  C10704            mov.b   0Ch+var_8[sp], [r7]
  FFF555E7  C5070501          mov.b   0Ch+var_7[sp], 1[r7]
  FFF555EB  C5070602          mov.b   0Ch+var_6[sp], 2[r7]
  FFF555EF  6619              mov.l   #1, r9
  FFF555F1  2E40              bra.b   loc_FFF55631  ; XREF OUT: 0xFFF55631:loc_FFF55631
loc_FFF555F3:
  ; XREF IN: 0xFFF555D4(Code_Near_Jump), 0xFFF555DB(Code_Near_Jump), 0xFFF555E2(Code_Near_Jump)
  FFF555F3  6639              mov.l   #3, r9
  FFF555F5  710808            add     #0Ch+var_4, sp, r8
  FFF555F8  EF76              mov.l   r7, r6
loc_FFF555FA:
  ; XREF IN: 0xFFF55606(Code_Near_Jump)
  FFF555FA  FD3861            movu.b  [r6+], r1
  FFF555FD  055B53FC          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF55601  FD2081            mov.b   r1, [r8+]
  FFF55604  6019              sub     #1, r9
  FFF55606  21F4              bne.b   loc_FFF555FA  ; XREF OUT: 0xFFF555FA:loc_FFF555FA
  FFF55608  6040              sub     #4, sp
  FFF5560A  F80401            mov.b   #1, 10h+var_10[sp]
  FFF5560D  71010C            add     #10h+var_4, sp, r1
  FFF55610  5BD3              movu.b  r13, r3
  FFF55612  5BC2              movu.b  r12, r2
  FFF55614  5BB4              movu.b  r11, r4
  FFF55616  054977FD          bsr.a   sub_FFF2CD5F  ; XREF OUT: 0xFFF2CD5F:sub_FFF2CD5F
  FFF5561A  6240              add     #4, sp
  FFF5561C  EF19              mov.l   r1, r9
  FFF5561E  6638              mov.l   #3, r8
  FFF55620  710608            add     #0Ch+var_4, sp, r6
loc_FFF55623:
  ; XREF IN: 0xFFF5562F(Code_Near_Jump)
  FFF55623  FD3861            movu.b  [r6+], r1
  FFF55626  05A353FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5562A  FD2071            mov.b   r1, [r7+]
  FFF5562D  6018              sub     #1, r8
  FFF5562F  21F4              bne.b   loc_FFF55623  ; XREF OUT: 0xFFF55623:loc_FFF55623
loc_FFF55631:
  ; XREF IN: 0xFFF555F1(Code_Near_Jump)
  FFF55631  59A502            movu.b  2[r10], r5
  FFF55634  755599            cmp     #-67h, r5
  FFF55637  211B              bne.b   loc_FFF55652  ; XREF OUT: 0xFFF55652:loc_FFF55652
  FFF55639  59A501            movu.b  1[r10], r5
  FFF5563C  755599            cmp     #-67h, r5
  FFF5563F  2113              bne.b   loc_FFF55652  ; XREF OUT: 0xFFF55652:loc_FFF55652
  FFF55641  58A5              movu.b  [r10], r5
  FFF55643  755599            cmp     #-67h, r5
  FFF55646  210C              bne.b   loc_FFF55652  ; XREF OUT: 0xFFF55652:loc_FFF55652
  FFF55648  C40A02            mov.b   0Ch+var_C[sp], 2[r10]
  FFF5564B  C50A0101          mov.b   0Ch+var_B[sp], 1[r10]
  FFF5564F  C10A02            mov.b   0Ch+var_A[sp], [r10]
loc_FFF55652:
  ; XREF IN: 0xFFF55637(Code_Near_Jump), 0xFFF5563F(Code_Near_Jump), 0xFFF55646(Code_Near_Jump)
  FFF55652  EF91              mov.l   r9, r1
  FFF55654  3F6D0B            rtsd    #2Ch, r6-r13
