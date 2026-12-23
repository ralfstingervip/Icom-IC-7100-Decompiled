; ============================================================================
; Function: sub_FFF3A786
; Address:  0xFFF3A786 - 0xFFF3A7DD (size=87 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A575 (sub_FFF3A52A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF58C80 (sub_FFF58C80) [Code_Near_Call]
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF4CB7D (sub_FFF4CB7D) [Code_Near_Call]
;   -> 0xFFF3A7FA (sub_FFF3A7FA) [Code_Near_Call]
; ============================================================================

sub_FFF3A786:
  ; XREF IN: 0xFFF3A575(Code_Near_Call)
  FFF3A786  7EA6              push.l  r6
  FFF3A788  05F8E401          bsr.a   sub_FFF58C80  ; XREF OUT: 0xFFF58C80:sub_FFF58C80
  FFF3A78C  6606              mov.l   #0, r6
  FFF3A78E  6101              cmp     #0, r1
  FFF3A790  202C              beq.b   loc_FFF3A7BC  ; XREF OUT: 0xFFF3A7BC:loc_FFF3A7BC
  FFF3A792  6631              mov.l   #3, r1
  FFF3A794  05E8D401          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF3A798  6101              cmp     #0, r1
  FFF3A79A  2122              bne.b   loc_FFF3A7BC  ; XREF OUT: 0xFFF3A7BC:loc_FFF3A7BC
  FFF3A79C  058F0002          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF3A7A0  6101              cmp     #0, r1
  FFF3A7A2  211A              bne.b   loc_FFF3A7BC  ; XREF OUT: 0xFFF3A7BC:loc_FFF3A7BC
  FFF3A7A4  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A7AA  6613              mov.l   #1, r3
  FFF3A7AC  595237            movu.b  37h[r5], r2
  FFF3A7AF  EF31              mov.l   r3, r1
  FFF3A7B1  05CC2301          bsr.a   sub_FFF4CB7D  ; XREF OUT: 0xFFF4CB7D:sub_FFF4CB7D
  FFF3A7B5  6101              cmp     #0, r1
  FFF3A7B7  1D                bne.s   loc_FFF3A7BC  ; XREF OUT: 0xFFF3A7BC:loc_FFF3A7BC
  FFF3A7B8  6616              mov.l   #1, r6
  FFF3A7BA  2E1E              bra.b   loc_FFF3A7D8  ; XREF OUT: 0xFFF3A7D8:loc_FFF3A7D8
loc_FFF3A7BC:
  ; XREF IN: 0xFFF3A790(Code_Near_Jump), 0xFFF3A79A(Code_Near_Jump), 0xFFF3A7A2(Code_Near_Jump), 0xFFF3A7B7(Code_Near_Jump)
  FFF3A7BC  FB4288080000      mov.l   #byte_888, r4  ; XREF OUT: 0x00000888:byte_888
  FFF3A7C2  B3C5              movu.b  0Eh[r4], r5
  FFF3A7C4  6105              cmp     #0, r5
  FFF3A7C6  2112              bne.b   loc_FFF3A7D8  ; XREF OUT: 0xFFF3A7D8:loc_FFF3A7D8
  FFF3A7C8  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A7CE  F15732            bset    #7, 32h[r5].b
  FFF3A7D1  6602              mov.l   #0, r2
  FFF3A7D3  6631              mov.l   #3, r1
  FFF3A7D5  392500            bsr.w   sub_FFF3A7FA  ; XREF OUT: 0xFFF3A7FA:sub_FFF3A7FA
loc_FFF3A7D8:
  ; XREF IN: 0xFFF3A7BA(Code_Near_Jump), 0xFFF3A7C6(Code_Near_Jump)
  FFF3A7D8  EF61              mov.l   r6, r1
  FFF3A7DA  3F6601            rtsd    #4, r6-r6
