; ============================================================================
; Function: sub_FFF55F00
; Address:  0xFFF55F00 - 0xFFF55F6A (size=106 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55FAE (sub_FFF55F6A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF55F00:
  ; XREF IN: 0xFFF55FAE(Code_Near_Call)
  FFF55F00  6E69              pushm   r6-r9
  FFF55F02  6040              sub     #4, sp
  FFF55F04  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF55F0A  DC55              mov.w   [r5], r5
  FFF55F0C  EF19              mov.l   r1, r9
  FFF55F0E  6355              mul     #5, r5
  FFF55F10  4B52              add     r5, r2
  FFF55F12  DF22              mov.w   r2, r2
  FFF55F14  6102              cmp     #0, r2
  FFF55F16  2806              bge.b   loc_FFF55F1C  ; XREF OUT: 0xFFF55F1C:loc_FFF55F1C
  FFF55F18  7222A005          add     #5A0h, r2, r2
loc_FFF55F1C:
  ; XREF IN: 0xFFF55F16(Code_Near_Jump)
  FFF55F1C  5F28              movu.w  r2, r8
  FFF55F1E  EF85              mov.l   r8, r5
  FFF55F20  FD74953C          divu    #3Ch, r5 ; '<'
  FFF55F24  5B56              movu.b  r5, r6
  FFF55F26  755618            cmp     #18h, r6
  FFF55F29  2905              blt.b   loc_FFF55F2E  ; XREF OUT: 0xFFF55F2E:loc_FFF55F2E
  FFF55F2B  7166E8            add     #-18h, r6, r6
loc_FFF55F2E:
  ; XREF IN: 0xFFF55F29(Code_Near_Jump)
  FFF55F2E  5B61              movu.b  r6, r1
  FFF55F30  05994AFC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF55F34  EF65              mov.l   r6, r5
  FFF55F36  75153C            mul     #3Ch, r5 ; '<'
  FFF55F39  4358              sub     r5, r8
  FFF55F3B  EF17              mov.l   r1, r7
  FFF55F3D  C301              mov.b   r1, 4+var_4[sp]
  FFF55F3F  5B81              movu.b  r8, r1
  FFF55F41  05884AFC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF55F45  FD8475            shlr    #4, r7, r5
  FFF55F48  754430            mov.l   #30h, r4 ; '0'
  FFF55F4B  4B45              add     r4, r5
  FFF55F4D  8009              mov.b   r1, 4+var_3[sp]
  FFF55F4F  C395              mov.b   r5, [r9]
  FFF55F51  64F7              and     #0Fh, r7
  FFF55F53  FD8415            shlr    #4, r1, r5
  FFF55F56  64F1              and     #0Fh, r1
  FFF55F58  4B47              add     r4, r7
  FFF55F5A  4B45              add     r4, r5
  FFF55F5C  4B41              add     r4, r1
  FFF55F5E  C79701            mov.b   r7, 1[r9]
  FFF55F61  C79502            mov.b   r5, 2[r9]
  FFF55F64  C79103            mov.b   r1, 3[r9]
  FFF55F67  3F6905            rtsd    #14h, r6-r9
