; ============================================================================
; Function: sub_FFF61296
; Address:  0xFFF61296 - 0xFFF6129E (size=100 bytes, chunks=2)
; Callees (5):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF77D9A (sub_FFF77D9A) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF61296..0xFFF6129E ---
sub_FFF61296:
  ; XREF IN: 0xFFF87718(Data_Offset)
  FFF61296  A902              mov.l   arg_C[sp], r2
  FFF61298  A889              mov.l   arg_8[sp], r1
  FFF6129A  04F57F01          bra.a   loc_FFF7928F  ; XREF OUT: 0xFFF7928F:loc_FFF7928F
; --- Chunk 0xFFF7928F..0xFFF792EB ---
loc_FFF7928F:
  ; XREF IN: 0xFFF6129A(Code_Near_Jump)
  FFF7928F  6E69              pushm   r6-r9
  FFF79291  6040              sub     #4, sp
  FFF79293  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF79299  EC49              mov.l   [r4], r9
  FFF7929B  EF16              mov.l   r1, r6
  FFF7929D  EC91              mov.l   [r9], r1
  FFF7929F  EF28              mov.l   r2, r8
  FFF792A1  05941200          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF792A5  EF03              mov.l   sp, r3
  FFF792A7  6622              mov.l   #2, r2
  FFF792A9  EF61              mov.l   r6, r1
  FFF792AB  39EFEA            bsr.w   sub_FFF77D9A  ; XREF OUT: 0xFFF77D9A:sub_FFF77D9A
  FFF792AE  711600            add     #0, r1, r6
  FFF792B1  212F              bne.b   loc_FFF792E0  ; XREF OUT: 0xFFF792E0:loc_FFF792E0
  FFF792B3  EC05              mov.l   14h+var_14[sp], r5
  FFF792B5  A85F              mov.l   4[r5], r7
  FFF792B7  AB7E              mov.l   34h[r7], r6
  FFF792B9  EF71              mov.l   r7, r1
  FFF792BB  392CE1            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF792BE  A964              mov.l   10h[r6], r4
  FFF792C0  596546            movu.b  46h[r6], r5
  FFF792C3  ED4F0C            mov.l   30h[r4], r15
  FFF792C6  6614              mov.l   #1, r4
  FFF792C8  FD6254            shll    r5, r4
  FFF792CB  7143FF            add     #-1, r4, r3
  FFF792CE  5383              and     r8, r3
  FFF792D0  FD6058            shlr    r5, r8
  FFF792D3  EF82              mov.l   r8, r2
  FFF792D5  EF71              mov.l   r7, r1
  FFF792D7  7F1F              jsr     r15
  FFF792D9  EF16              mov.l   r1, r6
  FFF792DB  EF71              mov.l   r7, r1
  FFF792DD  393EE1            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
loc_FFF792E0:
  ; XREF IN: 0xFFF792B1(Code_Near_Jump)
  FFF792E0  EC91              mov.l   [r9], r1
  FFF792E2  05691200          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF792E6  EF61              mov.l   r6, r1
  FFF792E8  3F6905            rtsd    #14h, r6-r9
