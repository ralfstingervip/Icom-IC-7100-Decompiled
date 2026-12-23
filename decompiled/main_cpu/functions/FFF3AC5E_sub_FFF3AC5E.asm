; ============================================================================
; Function: sub_FFF3AC5E
; Address:  0xFFF3AC5E - 0xFFF3ACD7 (size=121 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF3AB09 (sub_FFF3AADC) [Code_Near_Call]
;   <- 0xFFF3AB4F (sub_FFF3AB3E) [Code_Near_Call]
;   <- 0xFFF3ABB1 (sub_FFF3AB5C) [Code_Near_Call]
;   <- 0xFFF3AD39 (sub_FFF3AD28) [Code_Near_Call]
;   <- 0xFFF3AD56 (sub_FFF3AD28) [Code_Near_Jump]
;   <- 0xFFF3B016 (sub_FFF3AFD6) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF3AC31 (sub_FFF3AC31) [Code_Near_Call]
;   -> 0xFFF3ADF7 (sub_FFF3ADF7) [Code_Near_Call]
; ============================================================================

sub_FFF3AC5E:
  ; XREF IN: 0xFFF3AB09(Code_Near_Call), 0xFFF3AB4F(Code_Near_Call), 0xFFF3ABB1(Code_Near_Call), 0xFFF3AD39(Code_Near_Call), 0xFFF3AD56(Code_Near_Jump), 0xFFF3B016(Code_Near_Jump)
  FFF3AC5E  6E68              pushm   r6-r8
  FFF3AC60  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3AC66  EF18              mov.l   r1, r8
  FFF3AC68  EF27              mov.l   r2, r7
  FFF3AC6A  6606              mov.l   #0, r6
  FFF3AC6C  F457              btst    #7, [r5].b
  FFF3AC6E  2164              bne.b   loc_FFF3ACD2  ; XREF OUT: 0xFFF3ACD2:loc_FFF3ACD2
  FFF3AC70  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF3AC76  F457              btst    #7, [r5].b
  FFF3AC78  215A              bne.b   loc_FFF3ACD2  ; XREF OUT: 0xFFF3ACD2:loc_FFF3ACD2
  FFF3AC7A  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF3AC80  F457              btst    #7, [r5].b
  FFF3AC82  2150              bne.b   loc_FFF3ACD2  ; XREF OUT: 0xFFF3ACD2:loc_FFF3ACD2
  FFF3AC84  05413800          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF3AC88  6101              cmp     #0, r1
  FFF3AC8A  2148              bne.b   loc_FFF3ACD2  ; XREF OUT: 0xFFF3ACD2:loc_FFF3ACD2
  FFF3AC8C  5B77              movu.b  r7, r7
  FFF3AC8E  6107              cmp     #0, r7
  FFF3AC90  2140              bne.b   loc_FFF3ACD0  ; XREF OUT: 0xFFF3ACD0:loc_FFF3ACD0
  FFF3AC92  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AC98  5845              movu.b  [r4], r5
  FFF3AC9A  6105              cmp     #0, r5
  FFF3AC9C  FCDB50            sceq.l  r5
  FFF3AC9F  EF56              mov.l   r5, r6
  FFF3ACA1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3ACA7  F55732            btst    #7, 32h[r5].b
  FFF3ACAA  15                beq.s   loc_FFF3ACAF  ; XREF OUT: 0xFFF3ACAF:loc_FFF3ACAF
  FFF3ACAB  05E0F4FF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF3ACAF:
  ; XREF IN: 0xFFF3ACAA(Code_Near_Jump)
  FFF3ACAF  3982FF            bsr.w   sub_FFF3AC31  ; XREF OUT: 0xFFF3AC31:sub_FFF3AC31
  FFF3ACB2  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3ACB8  F84401            mov.b   #1, [r4]
  FFF3ACBB  C74801            mov.b   r8, 1[r4]
  FFF3ACBE  EF61              mov.l   r6, r1
  FFF3ACC0  393701            bsr.w   sub_FFF3ADF7  ; XREF OUT: 0xFFF3ADF7:sub_FFF3ADF7
  FFF3ACC3  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3ACC9  5845              movu.b  [r4], r5
  FFF3ACCB  753570            or      #70h, r5 ; 'p'
  FFF3ACCE  C345              mov.b   r5, [r4]
loc_FFF3ACD0:
  ; XREF IN: 0xFFF3AC90(Code_Near_Jump)
  FFF3ACD0  6616              mov.l   #1, r6
loc_FFF3ACD2:
  ; XREF IN: 0xFFF3AC6E(Code_Near_Jump), 0xFFF3AC78(Code_Near_Jump), 0xFFF3AC82(Code_Near_Jump), 0xFFF3AC8A(Code_Near_Jump)
  FFF3ACD2  EF61              mov.l   r6, r1
  FFF3ACD4  3F6803            rtsd    #0Ch, r6-r8
