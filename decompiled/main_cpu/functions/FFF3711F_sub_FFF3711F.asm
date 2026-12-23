; ============================================================================
; Function: sub_FFF3711F
; Address:  0xFFF3711F - 0xFFF37194 (size=117 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF239F3 (sub_FFF239E6) [Code_Near_Call]
;   <- 0xFFF23A19 (sub_FFF23A0C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF36F2F (sub_FFF36F2F) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF3711F:
  ; XREF IN: 0xFFF239F3(Code_Near_Call), 0xFFF23A19(Code_Near_Call)
  FFF3711F  6E6A              pushm   r6-r10
  FFF37121  FBF2AC070000      mov.l   #byte_7AC, r15  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37127  58F5              movu.b  [r15], r5
  FFF37129  FB7204FEF7FF      mov.l   #unk_FFF7FE04, r7  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF3712F  751530            mul     #30h, r5 ; '0'
  FFF37132  59FA02            movu.b  2[r15], r10
  FFF37135  4B57              add     r5, r7
  FFF37137  EFA6              mov.l   r10, r6
  FFF37139  5B18              movu.b  r1, r8
  FFF3713B  6609              mov.l   #0, r9
loc_FFF3713D:
  ; XREF IN: 0xFFF37153(Code_Near_Jump), 0xFFF3718D(Code_Near_Jump)
  FFF3713D  B07B              movu.b  1[r7], r3
  FFF3713F  5872              movu.b  [r7], r2
  FFF37141  5B61              movu.b  r6, r1
  FFF37143  EF84              mov.l   r8, r4
  FFF37145  055B3CFE          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF37149  5B16              movu.b  r1, r6
  FFF3714B  A97D              mov.l   14h[r7], r5
  FFF3714D  EF61              mov.l   r6, r1
  FFF3714F  7F15              jsr     r5
  FFF37151  6101              cmp     #0, r1
  FFF37153  21EA              bne.b   loc_FFF3713D  ; XREF OUT: 0xFFF3713D:loc_FFF3713D
  FFF37155  EF61              mov.l   r6, r1
  FFF37157  39D8FD            bsr.w   sub_FFF36F2F  ; XREF OUT: 0xFFF36F2F:sub_FFF36F2F
  FFF3715A  47A6              cmp     r10, r6
  FFF3715C  2033              beq.b   loc_FFF3718F  ; XREF OUT: 0xFFF3718F:loc_FFF3718F
  FFF3715E  47A1              cmp     r10, r1
  FFF37160  2B05              ble.b   loc_FFF37165  ; XREF OUT: 0xFFF37165:loc_FFF37165
  FFF37162  6108              cmp     #0, r8
  FFF37164  19                bne.s   loc_FFF3716D  ; XREF OUT: 0xFFF3716D:loc_FFF3716D
loc_FFF37165:
  ; XREF IN: 0xFFF37160(Code_Near_Jump)
  FFF37165  47A1              cmp     r10, r1
  FFF37167  2824              bge.b   loc_FFF3718B  ; XREF OUT: 0xFFF3718B:loc_FFF3718B
  FFF37169  6108              cmp     #0, r8
  FFF3716B  2120              bne.b   loc_FFF3718B  ; XREF OUT: 0xFFF3718B:loc_FFF3718B
loc_FFF3716D:
  ; XREF IN: 0xFFF37164(Code_Near_Jump)
  FFF3716D  FBF2AC070000      mov.l   #byte_7AC, r15  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37173  A975              mov.l   10h[r7], r5
  FFF37175  C7F102            mov.b   r1, 2[r15]
  FFF37178  7F15              jsr     r5
  FFF3717A  6621              mov.l   #2, r1
  FFF3717C  05DD15FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF37180  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF37186  F054              bset    #4, [r5].b
  FFF37188  6619              mov.l   #1, r9
  FFF3718A  0D                bra.s   loc_FFF3718F  ; XREF OUT: 0xFFF3718F:loc_FFF3718F
loc_FFF3718B:
  ; XREF IN: 0xFFF37167(Code_Near_Jump), 0xFFF3716B(Code_Near_Jump)
  FFF3718B  47A1              cmp     r10, r1
  FFF3718D  20B0              beq.b   loc_FFF3713D  ; XREF OUT: 0xFFF3713D:loc_FFF3713D
loc_FFF3718F:
  ; XREF IN: 0xFFF3715C(Code_Near_Jump), 0xFFF3718A(Code_Near_Jump)
  FFF3718F  EF91              mov.l   r9, r1
  FFF37191  3F6A05            rtsd    #14h, r6-r10
