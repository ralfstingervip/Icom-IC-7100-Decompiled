; ============================================================================
; Function: sub_FFF0A9AF
; Address:  0xFFF0A9AF - 0xFFF0A9E5 (size=54 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF0AB44 (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0AC0C (sub_FFF0ABEF) [Code_Near_Call]
;   <- 0xFFF0AD12 (sub_FFF0ACC8) [Code_Near_Call]
;   <- 0xFFF0AD20 (sub_FFF0ACC8) [Code_Near_Jump]
;   <- 0xFFF0AD37 (sub_FFF0AD23) [Code_Near_Jump]
;   <- 0xFFF0B6FC (sub_FFF0B6D1) [Code_Near_Call]
;   <- 0xFFF0B74D (sub_FFF0B727) [Code_Near_Call]
;   <- 0xFFF0B75B (sub_FFF0B727) [Code_Near_Jump]
;   <- 0xFFF0B7A2 (sub_FFF0B771) [Code_Near_Call]
;   <- 0xFFF0B7AE (sub_FFF0B771) [Code_Near_Call]
;   <- 0xFFF0BA05 (sub_FFF0B9B2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
; ============================================================================

sub_FFF0A9AF:
  ; XREF IN: 0xFFF0AB44(Code_Near_Call), 0xFFF0AC0C(Code_Near_Call), 0xFFF0AD12(Code_Near_Call), 0xFFF0AD20(Code_Near_Jump), 0xFFF0AD37(Code_Near_Jump), 0xFFF0B6FC(Code_Near_Call), 0xFFF0B74D(Code_Near_Call), 0xFFF0B75B(Code_Near_Jump), ... (+3)
  FFF0A9AF  6E67              pushm   r6-r7
  FFF0A9B1  6080              sub     #8, sp
  FFF0A9B3  EF16              mov.l   r1, r6
  FFF0A9B5  EF37              mov.l   r3, r7
  FFF0A9B7  EF01              mov.l   sp, r1
  FFF0A9B9  6653              mov.l   #5, r3
  FFF0A9BB  054F0001          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF0A9BF  B105              movu.b  8+var_4[sp], r5
  FFF0A9C1  5B77              movu.b  r7, r7
  FFF0A9C3  FD2065            mov.b   r5, [r6+]
  FFF0A9C6  B08D              movu.b  8+var_5[sp], r5
  FFF0A9C8  FD2065            mov.b   r5, [r6+]
  FFF0A9CB  B085              movu.b  8+var_6[sp], r5
  FFF0A9CD  FD2065            mov.b   r5, [r6+]
  FFF0A9D0  B00D              movu.b  8+var_7[sp], r5
  FFF0A9D2  FD2065            mov.b   r5, [r6+]
  FFF0A9D5  5805              movu.b  8+var_8[sp], r5
  FFF0A9D7  6107              cmp     #0, r7
  FFF0A9D9  1C                bne.s   loc_FFF0A9DD  ; XREF OUT: 0xFFF0A9DD:loc_FFF0A9DD
  FFF0A9DA  6105              cmp     #0, r5
  FFF0A9DC  14                beq.s   loc_FFF0A9E0  ; XREF OUT: 0xFFF0A9E0:loc_FFF0A9E0
loc_FFF0A9DD:
  ; XREF IN: 0xFFF0A9D9(Code_Near_Jump)
  FFF0A9DD  FD2065            mov.b   r5, [r6+]
loc_FFF0A9E0:
  ; XREF IN: 0xFFF0A9DC(Code_Near_Jump)
  FFF0A9E0  EF61              mov.l   r6, r1
  FFF0A9E2  3F6704            rtsd    #10h, r6-r7
