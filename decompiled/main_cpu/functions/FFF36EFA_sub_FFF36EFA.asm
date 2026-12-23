; ============================================================================
; Function: sub_FFF36EFA
; Address:  0xFFF36EFA - 0xFFF36F2F (size=53 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF36F35 (sub_FFF36F2F) [Code_Near_Call]
;   <- 0xFFF36F63 (sub_FFF36F2F) [Code_Near_Call]
;   <- 0xFFF37021 (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF3702E (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF3705C (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF370CD (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF3759F (sub_FFF37575) [Code_Near_Call]
;   <- 0xFFF375AC (sub_FFF37575) [Code_Near_Call]
;   <- 0xFFF375B7 (sub_FFF37575) [Code_Near_Call]
; ============================================================================

sub_FFF36EFA:
  ; XREF IN: 0xFFF36F35(Code_Near_Call), 0xFFF36F63(Code_Near_Call), 0xFFF37021(Code_Near_Call), 0xFFF3702E(Code_Near_Call), 0xFFF3705C(Code_Near_Call), 0xFFF370CD(Code_Near_Call), 0xFFF3759F(Code_Near_Call), 0xFFF375AC(Code_Near_Call), ... (+1)
  FFF36EFA  6E69              pushm   r6-r9
  FFF36EFC  5B18              movu.b  r1, r8
  FFF36EFE  EF89              mov.l   r8, r9
  FFF36F00  6607              mov.l   #0, r7
  FFF36F02  FB6218FEF7FF      mov.l   #unk_FFF7FE18, r6  ; XREF OUT: 0xFFF7FE18:unk_FFF7FE18
  FFF36F08  2E1C              bra.b   loc_FFF36F24  ; XREF OUT: 0xFFF36F24:loc_FFF36F24
loc_FFF36F0A:
  ; XREF IN: 0xFFF36F2A(Code_Near_Jump)
  FFF36F0A  FB22AC070000      mov.l   #byte_7AC, r2  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36F10  5824              movu.b  [r2], r4
  FFF36F12  EF71              mov.l   r7, r1
  FFF36F14  751430            mul     #30h, r4 ; '0'
  FFF36F17  4B64              add     r6, r4
  FFF36F19  EC44              mov.l   [r4], r4
  FFF36F1B  7F14              jsr     r4
  FFF36F1D  6101              cmp     #0, r1
  FFF36F1F  13                beq.s   loc_FFF36F22  ; XREF OUT: 0xFFF36F22:loc_FFF36F22
  FFF36F20  6018              sub     #1, r8
loc_FFF36F22:
  ; XREF IN: 0xFFF36F1F(Code_Near_Jump)
  FFF36F22  6217              add     #1, r7
loc_FFF36F24:
  ; XREF IN: 0xFFF36F08(Code_Near_Jump)
  FFF36F24  5B77              movu.b  r7, r7
  FFF36F26  5B81              movu.b  r8, r1
  FFF36F28  4797              cmp     r9, r7
  FFF36F2A  2BE0              ble.b   loc_FFF36F0A  ; XREF OUT: 0xFFF36F0A:loc_FFF36F0A
  FFF36F2C  3F6904            rtsd    #10h, r6-r9
