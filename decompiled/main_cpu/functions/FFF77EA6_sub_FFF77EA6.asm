; ============================================================================
; Function: sub_FFF77EA6
; Address:  0xFFF77EA6 - 0xFFF77EE7 (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF783D5 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF798A9 (sub_FFF79885) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
; ============================================================================

sub_FFF77EA6:
  ; XREF IN: 0xFFF783D5(Code_Near_Call), 0xFFF798A9(Code_Near_Call)
  FFF77EA6  6E68              pushm   r6-r8
  FFF77EA8  7100F0            add     #-10h, sp, sp
  FFF77EAB  EF17              mov.l   r1, r7
  FFF77EAD  EF28              mov.l   r2, r8
  FFF77EAF  F82600            mov.l   #0, [r2]
  FFF77EB2  EF01              mov.l   sp, r1
  FFF77EB4  754310            mov.l   #10h, r3
  FFF77EB7  EF72              mov.l   r7, r2
  FFF77EB9  05CF2600          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF77EBD  6101              cmp     #0, r1
  FFF77EBF  2125              bne.b   loc_FFF77EE4  ; XREF OUT: 0xFFF77EE4:loc_FFF77EE4
  FFF77EC1  FB62347FF8FF      mov.l   #byte_FFF87F34, r6; BE32 data -> 0xFFF9F9FF  ; XREF OUT: 0xFFF87F34:byte_FFF87F34
  FFF77EC7  2E13              bra.b   loc_FFF77EDA  ; XREF OUT: 0xFFF77EDA:loc_FFF77EDA
loc_FFF77EC9:
  ; XREF IN: 0xFFF77EE2(Code_Near_Jump)
  FFF77EC9  FB36FF            mov.l   #-1, r3
  FFF77ECC  EF01              mov.l   sp, r1
  FFF77ECE  7F83              scmpu
  FFF77ED0  18                bne.s   loc_FFF77ED8  ; XREF OUT: 0xFFF77ED8:loc_FFF77ED8
  FFF77ED1  E386              mov.l   r6, [r8]
  FFF77ED3  6601              mov.l   #0, r1
  FFF77ED5  3F6807            rtsd    #1Ch, r6-r8
loc_FFF77ED8:
  ; XREF IN: 0xFFF77ED0(Code_Near_Jump)
  FFF77ED8  6286              add     #8, r6
loc_FFF77EDA:
  ; XREF IN: 0xFFF77EC7(Code_Near_Jump)
  FFF77EDA  EC62              mov.l   [r6], r2
  FFF77EDC  FB1AF8B9          mov.l   #-4608h, r1
  FFF77EE0  6102              cmp     #0, r2
  FFF77EE2  21E7              bne.b   loc_FFF77EC9  ; XREF OUT: 0xFFF77EC9:loc_FFF77EC9
loc_FFF77EE4:
  ; XREF IN: 0xFFF77EBF(Code_Near_Jump)
  FFF77EE4  3F6807            rtsd    #1Ch, r6-r8
