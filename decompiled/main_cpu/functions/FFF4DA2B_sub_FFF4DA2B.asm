; ============================================================================
; Function: sub_FFF4DA2B
; Address:  0xFFF4DA2B - 0xFFF4DA8B (size=96 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D925 (sub_FFF4D907) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF57435 (sub_FFF57435) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF57144 (sub_FFF57144) [Code_Near_Call]
;   -> 0xFFF57443 (sub_FFF57443) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
; ============================================================================

sub_FFF4DA2B:
  ; XREF IN: 0xFFF4D925(Code_Near_Call)
  FFF4DA2B  6E69              pushm   r6-r9
  FFF4DA2D  6080              sub     #8, sp
  FFF4DA2F  6609              mov.l   #0, r9
  FFF4DA31  D309              mov.w   r9, 8+var_8[sp]
  FFF4DA33  5B18              movu.b  r1, r8
  FFF4DA35  EF27              mov.l   r2, r7
  FFF4DA37  05FE9900          bsr.a   sub_FFF57435  ; XREF OUT: 0xFFF57435:sub_FFF57435
  FFF4DA3B  9081              mov.w   r1, 8+var_4[sp]
  FFF4DA3D  D301              mov.w   r1, 8+var_8[sp]
  FFF4DA3F  0514B200          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4DA43  6101              cmp     #0, r1
  FFF4DA45  2041              beq.b   loc_FFF4DA86  ; XREF OUT: 0xFFF4DA86:loc_FFF4DA86
  FFF4DA47  7116FF            add     #-1, r1, r6
  FFF4DA4A  2E12              bra.b   loc_FFF4DA5C  ; XREF OUT: 0xFFF4DA5C:loc_FFF4DA5C
loc_FFF4DA4C:
  ; XREF IN: 0xFFF4DA60(Code_Near_Jump)
  FFF4DA4C  B881              movu.w  8+var_4[sp], r1
  FFF4DA4E  6602              mov.l   #0, r2
  FFF4DA50  5F63              movu.w  r6, r3
  FFF4DA52  EF84              mov.l   r8, r4
  FFF4DA54  054CD3FC          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF4DA58  9081              mov.w   r1, 8+var_4[sp]
  FFF4DA5A  6017              sub     #1, r7
loc_FFF4DA5C:
  ; XREF IN: 0xFFF4DA4A(Code_Near_Jump)
  FFF4DA5C  5B77              movu.b  r7, r7
  FFF4DA5E  6107              cmp     #0, r7
  FFF4DA60  21EC              bne.b   loc_FFF4DA4C  ; XREF OUT: 0xFFF4DA4C:loc_FFF4DA4C
  FFF4DA62  6040              sub     #4, sp
  FFF4DA64  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF4DA67  710204            add     #0Ch+var_8, sp, r2
  FFF4DA6A  710108            add     #0Ch+var_4, sp, r1
  FFF4DA6D  6603              mov.l   #0, r3
  FFF4DA6F  EF84              mov.l   r8, r4
  FFF4DA71  05D39600          bsr.a   sub_FFF57144  ; XREF OUT: 0xFFF57144:sub_FFF57144
  FFF4DA75  6240              add     #4, sp
  FFF4DA77  B881              movu.w  8+var_4[sp], r1
  FFF4DA79  06C401            cmp     [sp].uw, r1
  FFF4DA7C  12                beq.s   loc_FFF4DA86  ; XREF OUT: 0xFFF4DA86:loc_FFF4DA86
  FFF4DA7D  05C69900          bsr.a   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
  FFF4DA81  390EF8            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4DA84  6619              mov.l   #1, r9
loc_FFF4DA86:
  ; XREF IN: 0xFFF4DA45(Code_Near_Jump), 0xFFF4DA7C(Code_Near_Jump)
  FFF4DA86  EF91              mov.l   r9, r1
  FFF4DA88  3F6906            rtsd    #18h, r6-r9
