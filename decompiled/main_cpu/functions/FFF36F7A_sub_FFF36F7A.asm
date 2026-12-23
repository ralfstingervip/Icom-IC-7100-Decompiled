; ============================================================================
; Function: sub_FFF36F7A
; Address:  0xFFF36F7A - 0xFFF36FBC (size=66 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF37115 (sub_FFF370FC) [Code_Near_Call]
;   <- 0xFFF374A2 (sub_FFF3747D) [Code_Near_Call]
;   <- 0xFFF374E0 (sub_FFF374C2) [Code_Near_Call]
;   <- 0xFFF37537 (sub_FFF37518) [Code_Near_Call]
; ============================================================================

sub_FFF36F7A:
  ; XREF IN: 0xFFF37115(Code_Near_Call), 0xFFF374A2(Code_Near_Call), 0xFFF374E0(Code_Near_Call), 0xFFF37537(Code_Near_Call)
  FFF36F7A  6E69              pushm   r6-r9
  FFF36F7C  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36F82  5855              movu.b  [r5], r5
  FFF36F84  FB8204FEF7FF      mov.l   #unk_FFF7FE04, r8  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF36F8A  751530            mul     #30h, r5 ; '0'
  FFF36F8D  4B58              add     r5, r8
  FFF36F8F  EF27              mov.l   r2, r7
  FFF36F91  7549FF            mov.l   #-1, r9
  FFF36F94  EF16              mov.l   r1, r6
  FFF36F96  2E1A              bra.b   loc_FFF36FB0  ; XREF OUT: 0xFFF36FB0:loc_FFF36FB0
loc_FFF36F98:
  ; XREF IN: 0xFFF36FB5(Code_Near_Jump)
  FFF36F98  ED8505            mov.l   14h[r8], r5
  FFF36F9B  EF61              mov.l   r6, r1
  FFF36F9D  7F15              jsr     r5
  FFF36F9F  6101              cmp     #0, r1
  FFF36FA1  210D              bne.b   loc_FFF36FAE  ; XREF OUT: 0xFFF36FAE:loc_FFF36FAE
  FFF36FA3  5B77              movu.b  r7, r7
  FFF36FA5  6107              cmp     #0, r7
  FFF36FA7  14                beq.s   loc_FFF36FAB  ; XREF OUT: 0xFFF36FAB:loc_FFF36FAB
  FFF36FA8  6017              sub     #1, r7
  FFF36FAA  0C                bra.s   loc_FFF36FAE  ; XREF OUT: 0xFFF36FAE:loc_FFF36FAE
loc_FFF36FAB:
  ; XREF IN: 0xFFF36FA7(Code_Near_Jump)
  FFF36FAB  EF69              mov.l   r6, r9
  FFF36FAD  0A                bra.s   loc_FFF36FB7  ; XREF OUT: 0xFFF36FB7:loc_FFF36FB7
loc_FFF36FAE:
  ; XREF IN: 0xFFF36FA1(Code_Near_Jump), 0xFFF36FAA(Code_Near_Jump)
  FFF36FAE  6216              add     #1, r6
loc_FFF36FB0:
  ; XREF IN: 0xFFF36F96(Code_Near_Jump)
  FFF36FB0  5B66              movu.b  r6, r6
  FFF36FB2  458601            cmp     1[r8], r6
  FFF36FB5  2BE3              ble.b   loc_FFF36F98  ; XREF OUT: 0xFFF36F98:loc_FFF36F98
loc_FFF36FB7:
  ; XREF IN: 0xFFF36FAD(Code_Near_Jump)
  FFF36FB7  5B91              movu.b  r9, r1
  FFF36FB9  3F6904            rtsd    #10h, r6-r9
