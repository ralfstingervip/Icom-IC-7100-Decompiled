; ============================================================================
; Function: sub_FFF0A529
; Address:  0xFFF0A529 - 0xFFF0A5A9 (size=128 bytes, chunks=1)
; Callees (9):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ABEE (sub_FFF1ABEE) [Code_Near_Call]
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF10BE0 (sub_FFF10BE0) [Code_Near_Call]
; ============================================================================

sub_FFF0A529:
  ; XREF IN: 0xFFF7DD34(Data_Offset)
  FFF0A529  6E68              pushm   r6-r8
  FFF0A52B  6040              sub     #4, sp
  FFF0A52D  EF17              mov.l   r1, r7
  FFF0A52F  057B9003          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A533  6628              mov.l   #2, r8
  FFF0A535  6101              cmp     #0, r1
  FFF0A537  216D              bne.b   loc_FFF0A5A4  ; XREF OUT: 0xFFF0A5A4:loc_FFF0A5A4
  FFF0A539  05D46600          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF0A53D  EF16              mov.l   r1, r6
  FFF0A53F  7E21              abs     r1
  FFF0A541  5F12              movu.w  r1, r2
  FFF0A543  EF01              mov.l   sp, r1
  FFF0A545  6633              mov.l   #3, r3
  FFF0A547  05C30401          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF0A54B  6106              cmp     #0, r6
  FFF0A54D  2805              bge.b   loc_FFF0A552  ; XREF OUT: 0xFFF0A552:loc_FFF0A552
  FFF0A54F  F80401            mov.b   #1, 4+var_4[sp]
loc_FFF0A552:
  ; XREF IN: 0xFFF0A54D(Code_Near_Jump)
  FFF0A552  5B73              movu.b  r7, r3
  FFF0A554  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0A55A  710102            add     #4+var_2, sp, r1
  FFF0A55D  05910601          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF0A561  EF01              mov.l   sp, r1
  FFF0A563  6632              mov.l   #3, r2
  FFF0A565  056E0501          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF0A569  6101              cmp     #0, r1
  FFF0A56B  2039              beq.b   loc_FFF0A5A4  ; XREF OUT: 0xFFF0A5A4:loc_FFF0A5A4
  FFF0A56D  5807              movu.b  4+var_4[sp], r7
  FFF0A56F  6117              cmp     #1, r7
  FFF0A571  2A33              bgt.b   loc_FFF0A5A4  ; XREF OUT: 0xFFF0A5A4:loc_FFF0A5A4
  FFF0A573  710101            add     #4+var_3, sp, r1
  FFF0A576  05F50301          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF0A57A  76010F27          cmp     #270Fh, r1
  FFF0A57E  2A26              bgt.b   loc_FFF0A5A4  ; XREF OUT: 0xFFF0A5A4:loc_FFF0A5A4
  FFF0A580  EF16              mov.l   r1, r6
  FFF0A582  6107              cmp     #0, r7
  FFF0A584  15                beq.s   loc_FFF0A589  ; XREF OUT: 0xFFF0A589:loc_FFF0A589
  FFF0A585  DF66              mov.w   r6, r6
  FFF0A587  7E16              neg     r6
loc_FFF0A589:
  ; XREF IN: 0xFFF0A584(Code_Near_Jump)
  FFF0A589  05D57001          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF0A58D  6111              cmp     #1, r1
  FFF0A58F  1D                bne.s   loc_FFF0A594  ; XREF OUT: 0xFFF0A594:loc_FFF0A594
  FFF0A590  05F4B2FF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
loc_FFF0A594:
  ; XREF IN: 0xFFF0A58F(Code_Near_Jump)
  FFF0A594  DF61              mov.w   r6, r1
  FFF0A596  054A6600          bsr.a   sub_FFF10BE0  ; XREF OUT: 0xFFF10BE0:sub_FFF10BE0
  FFF0A59A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0A5A0  F054              bset    #4, [r5].b
  FFF0A5A2  6608              mov.l   #0, r8
loc_FFF0A5A4:
  ; XREF IN: 0xFFF0A537(Code_Near_Jump), 0xFFF0A56B(Code_Near_Jump), 0xFFF0A571(Code_Near_Jump), 0xFFF0A57E(Code_Near_Jump)
  FFF0A5A4  EF81              mov.l   r8, r1
  FFF0A5A6  3F6804            rtsd    #10h, r6-r8
