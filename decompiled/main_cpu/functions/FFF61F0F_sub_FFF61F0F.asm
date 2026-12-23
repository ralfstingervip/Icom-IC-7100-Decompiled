; ============================================================================
; Function: sub_FFF61F0F
; Address:  0xFFF61F0F - 0xFFF61F85 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF62283 (sub_FFF62277) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F0A0: '---.---.--'
; ============================================================================

sub_FFF61F0F:
  ; XREF IN: 0xFFF62283(Code_Near_Call)
  FFF61F0F  6E67              pushm   r6-r7
  FFF61F11  7100EC            add     #-14h, sp, sp
  FFF61F14  EF26              mov.l   r2, r6
  FFF61F16  FB22A0F0F9FF      mov.l   #asc_FFF9F0A0, r2; "---.---.--"  ; XREF OUT: 0xFFF9F0A0:asc_FFF9F0A0
  FFF61F1C  66A3              mov.l   #0Ah, r3
  FFF61F1E  EF17              mov.l   r1, r7
  FFF61F20  7F8F              smovf
  FFF61F22  6106              cmp     #0, r6
  FFF61F24  205E              beq.b   loc_FFF61F82  ; XREF OUT: 0xFFF61F82:loc_FFF61F82
  FFF61F26  EF01              mov.l   sp, r1
  FFF61F28  6653              mov.l   #5, r3
  FFF61F2A  EF62              mov.l   r6, r2
  FFF61F2C  05DE8AFB          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF61F30  EF02              mov.l   sp, r2
  FFF61F32  710108            add     #14h+var_C, sp, r1
  FFF61F35  6653              mov.l   #5, r3
  FFF61F37  053A8BFB          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF61F3B  710208            add     #14h+var_C, sp, r2
  FFF61F3E  EF24              mov.l   r2, r4
  FFF61F40  66A3              mov.l   #0Ah, r3
loc_FFF61F42:
  ; XREF IN: 0xFFF61F4C(Code_Near_Jump)
  FFF61F42  5845              movu.b  [r4], r5
  FFF61F44  715530            add     #30h, r5, r5 ; '0'
  FFF61F47  FD2045            mov.b   r5, [r4+]
  FFF61F4A  6013              sub     #1, r3
  FFF61F4C  21F6              bne.b   loc_FFF61F42  ; XREF OUT: 0xFFF61F42:loc_FFF61F42
  FFF61F4E  6603              mov.l   #0, r3
  FFF61F50  0A                bra.s   loc_FFF61F5A  ; XREF OUT: 0xFFF61F5A:loc_FFF61F5A
loc_FFF61F51:
  ; XREF IN: 0xFFF61F64(Code_Near_Jump)
  FFF61F51  6133              cmp     #3, r3
  FFF61F53  2813              bge.b   loc_FFF61F66  ; XREF OUT: 0xFFF61F66:loc_FFF61F66
  FFF61F55  F84420            mov.b   #20h, [r4] ; ' '
  FFF61F58  6213              add     #1, r3
loc_FFF61F5A:
  ; XREF IN: 0xFFF61F50(Code_Near_Jump)
  FFF61F5A  5B33              movu.b  r3, r3
  FFF61F5C  FF2423            add     r2, r3, r4
  FFF61F5F  5845              movu.b  [r4], r5
  FFF61F61  755530            cmp     #30h, r5 ; '0'
  FFF61F64  20ED              beq.b   loc_FFF61F51  ; XREF OUT: 0xFFF61F51:loc_FFF61F51
loc_FFF61F66:
  ; XREF IN: 0xFFF61F53(Code_Near_Jump)
  FFF61F66  EF71              mov.l   r7, r1
  FFF61F68  710209            add     #14h+var_B, sp, r2
  FFF61F6B  6633              mov.l   #3, r3
  FFF61F6D  7F8F              smovf
  FFF61F6F  717104            add     #4, r7, r1
  FFF61F72  71020C            add     #14h+var_8, sp, r2
  FFF61F75  6633              mov.l   #3, r3
  FFF61F77  7F8F              smovf
  FFF61F79  71030F            add     #14h+var_5, sp, r3
  FFF61F7C  D43704            mov.w   [r3], 8[r7]
  FFF61F7F  3F6707            rtsd    #1Ch, r6-r7
loc_FFF61F82:
  ; XREF IN: 0xFFF61F24(Code_Near_Jump)
  FFF61F82  3F6707            rtsd    #1Ch, r6-r7
