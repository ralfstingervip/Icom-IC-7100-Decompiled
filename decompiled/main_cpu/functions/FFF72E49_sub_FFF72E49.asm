; ============================================================================
; Function: sub_FFF72E49
; Address:  0xFFF72E49 - 0xFFF72E94 (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF72FF1 (sub_FFF72F1A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7704D (sub_FFF7704D) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF72E49:
  ; XREF IN: 0xFFF72FF1(Code_Near_Call)
  FFF72E49  6E6A              pushm   r6-r10
  FFF72E4B  7100F0            add     #-10h, sp, sp
  FFF72E4E  ED181E            mov.l   78h[r1], r8
  FFF72E51  7126FE            add     #-2, r2, r6
  FFF72E54  ED8520            mov.l   80h[r8], r5
  FFF72E57  6617              mov.l   #1, r7
  FFF72E59  FD6256            shll    r5, r6
  FFF72E5C  06898624          add     90h[r8].l, r6
  FFF72E60  FD6257            shll    r5, r7
  FFF72E63  EF19              mov.l   r1, r9
  FFF72E65  EF0A              mov.l   sp, r10
loc_FFF72E67:
  ; XREF IN: 0xFFF72E82(Code_Near_Jump), 0xFFF72E8F(Code_Near_Jump)
  FFF72E67  6107              cmp     #0, r7
  FFF72E69  2B28              ble.b   loc_FFF72E91  ; XREF OUT: 0xFFF72E91:loc_FFF72E91
  FFF72E6B  6017              sub     #1, r7
  FFF72E6D  7EAA              push.l  r10
  FFF72E6F  ED8422            mov.l   88h[r8], r4
  FFF72E72  6623              mov.l   #2, r3
  FFF72E74  EF91              mov.l   r9, r1
  FFF72E76  EF62              mov.l   r6, r2
  FFF72E78  05D54100          bsr.a   sub_FFF7704D  ; XREF OUT: 0xFFF7704D:sub_FFF7704D
  FFF72E7C  6240              add     #4, sp
  FFF72E7E  6216              add     #1, r6
  FFF72E80  6101              cmp     #0, r1
  FFF72E82  21E5              bne.b   loc_FFF72E67  ; XREF OUT: 0xFFF72E67:loc_FFF72E67
  FFF72E84  EC05              mov.l   10h+var_10[sp], r5
  FFF72E86  EF01              mov.l   sp, r1
  FFF72E88  F856FF            mov.l   #-1, [r5]
  FFF72E8B  05624400          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
  FFF72E8F  2ED8              bra.b   loc_FFF72E67  ; XREF OUT: 0xFFF72E67:loc_FFF72E67
loc_FFF72E91:
  ; XREF IN: 0xFFF72E69(Code_Near_Jump)
  FFF72E91  3F6A09            rtsd    #24h, r6-r10
