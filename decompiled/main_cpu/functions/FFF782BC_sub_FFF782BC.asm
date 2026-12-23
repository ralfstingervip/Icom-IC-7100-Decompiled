; ============================================================================
; Function: sub_FFF782BC
; Address:  0xFFF782BC - 0xFFF78326 (size=106 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF60E3D (sub_FFF60DFF) [Code_Near_Call]
;   <- 0xFFF60E69 (sub_FFF60E63) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF77D9A (sub_FFF77D9A) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF782BC:
  ; XREF IN: 0xFFF60E3D(Code_Near_Call), 0xFFF60E69(Code_Near_Call)
  FFF782BC  6E69              pushm   r6-r9
  FFF782BE  6040              sub     #4, sp
  FFF782C0  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF782C6  EC49              mov.l   [r4], r9
  FFF782C8  EF16              mov.l   r1, r6
  FFF782CA  EC91              mov.l   [r9], r1
  FFF782CC  EF37              mov.l   r3, r7
  FFF782CE  EF28              mov.l   r2, r8
  FFF782D0  05652200          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF782D4  EF03              mov.l   sp, r3
  FFF782D6  6602              mov.l   #0, r2
  FFF782D8  EF61              mov.l   r6, r1
  FFF782DA  39C0FA            bsr.w   sub_FFF77D9A  ; XREF OUT: 0xFFF77D9A:sub_FFF77D9A
  FFF782DD  711600            add     #0, r1, r6
  FFF782E0  213B              bne.b   loc_FFF7831B  ; XREF OUT: 0xFFF7831B:loc_FFF7831B
  FFF782E2  6107              cmp     #0, r7
  FFF782E4  2027              beq.b   loc_FFF7830B  ; XREF OUT: 0xFFF7830B:loc_FFF7830B
  FFF782E6  6117              cmp     #1, r7
  FFF782E8  17                beq.s   loc_FFF782EF  ; XREF OUT: 0xFFF782EF:loc_FFF782EF
  FFF782E9  6127              cmp     #2, r7
  FFF782EB  2018              beq.b   loc_FFF78303  ; XREF OUT: 0xFFF78303:loc_FFF78303
  FFF782ED  2E2A              bra.b   loc_FFF78317  ; XREF OUT: 0xFFF78317:loc_FFF78317
loc_FFF782EF:
  ; XREF IN: 0xFFF782E8(Code_Near_Jump)
  FFF782EF  EC04              mov.l   4+var_4[sp], r4
  FFF782F1  B84D              movu.w  2[r4], r5
  FFF782F3  7C35              btst    #3, r5
  FFF782F5  17                beq.s   loc_FFF782FC  ; XREF OUT: 0xFFF782FC:loc_FFF782FC
  FFF782F6  A84D              mov.l   4[r4], r5
  FFF782F8  E5540502          mov.l   14h[r5], 8[r4]
loc_FFF782FC:
  ; XREF IN: 0xFFF782F5(Code_Near_Jump)
  FFF782FC  EC05              mov.l   4+var_4[sp], r5
  FFF782FE  06895802          add     8[r5].l, r8
  FFF78302  09                bra.s   loc_FFF7830B  ; XREF OUT: 0xFFF7830B:loc_FFF7830B
loc_FFF78303:
  ; XREF IN: 0xFFF782EB(Code_Near_Jump)
  FFF78303  EC04              mov.l   4+var_4[sp], r4
  FFF78305  A84D              mov.l   4[r4], r5
  FFF78307  06895805          add     14h[r5].l, r8
loc_FFF7830B:
  ; XREF IN: 0xFFF782E4(Code_Near_Jump), 0xFFF78302(Code_Near_Jump)
  FFF7830B  EC05              mov.l   4+var_4[sp], r5
  FFF7830D  FD744800          max     #0, r8
  FFF78311  E75802            mov.l   r8, 8[r5]
  FFF78314  EF86              mov.l   r8, r6
  FFF78316  0D                bra.s   loc_FFF7831B  ; XREF OUT: 0xFFF7831B:loc_FFF7831B
loc_FFF78317:
  ; XREF IN: 0xFFF782ED(Code_Near_Jump)
  FFF78317  FB6AEAB9          mov.l   #-4616h, r6
loc_FFF7831B:
  ; XREF IN: 0xFFF782E0(Code_Near_Jump), 0xFFF78316(Code_Near_Jump)
  FFF7831B  EC91              mov.l   [r9], r1
  FFF7831D  052E2200          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF78321  EF61              mov.l   r6, r1
  FFF78323  3F6905            rtsd    #14h, r6-r9
