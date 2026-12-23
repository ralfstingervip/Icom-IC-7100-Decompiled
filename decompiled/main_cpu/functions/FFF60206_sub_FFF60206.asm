; ============================================================================
; Function: sub_FFF60206
; Address:  0xFFF60206 - 0xFFF60259 (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60A0D (sub_FFF60775) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF5D1E4 (sub_FFF5D1E4) [Code_Near_Call]
; ============================================================================

sub_FFF60206:
  ; XREF IN: 0xFFF60A0D(Code_Near_Call)
  FFF60206  6E68              pushm   r6-r8
  FFF60208  EF26              mov.l   r2, r6
  FFF6020A  EF12              mov.l   r1, r2
  FFF6020C  EF37              mov.l   r3, r7
  FFF6020E  B34B              movu.b  0Dh[r4], r3
  FFF60210  A901              mov.l   arg_0[sp], r1
  FFF60212  EF48              mov.l   r4, r8
  FFF60214  39C5CF            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF60217  6101              cmp     #0, r1
  FFF60219  203D              beq.b   loc_FFF60256  ; XREF OUT: 0xFFF60256:loc_FFF60256
  FFF6021B  ED0F06            mov.l   arg_8[sp], r15
  FFF6021E  ECF3              mov.l   [r15], r3
  FFF60220  4763              cmp     r6, r3
  FFF60222  2834              bge.b   loc_FFF60256  ; XREF OUT: 0xFFF60256:loc_FFF60256
  FFF60224  AA05              mov.l   arg_10[sp], r5
  FFF60226  5854              movu.b  [r5], r4
  FFF60228  5B75              movu.b  r7, r5
  FFF6022A  4754              cmp     r5, r4
  FFF6022C  211C              bne.b   loc_FFF60248  ; XREF OUT: 0xFFF60248:loc_FFF60248
  FFF6022E  A98D              mov.l   arg_C[sp], r5
  FFF60230  DD8206            mov.w   0Ch[r8], r2
  FFF60233  EC53              mov.l   [r5], r3
  FFF60235  6042              sub     #4, r2
  FFF60237  ED8102            mov.l   8[r8], r1
  FFF6023A  5B22              movu.b  r2, r2
  FFF6023C  39A8CF            bsr.w   sub_FFF5D1E4  ; XREF OUT: 0xFFF5D1E4:sub_FFF5D1E4
  FFF6023F  A98D              mov.l   arg_C[sp], r5
  FFF60241  ED0F06            mov.l   arg_8[sp], r15
  FFF60244  E351              mov.l   r1, [r5]
  FFF60246  ECF3              mov.l   [r15], r3
loc_FFF60248:
  ; XREF IN: 0xFFF6022C(Code_Near_Jump)
  FFF60248  A90C              mov.l   arg_4[sp], r4
  FFF6024A  6213              add     #1, r3
  FFF6024C  E3F3              mov.l   r3, [r15]
  FFF6024E  EC45              mov.l   [r4], r5
  FFF60250  06898505          add     14h[r8].l, r5
  FFF60254  E345              mov.l   r5, [r4]
loc_FFF60256:
  ; XREF IN: 0xFFF60219(Code_Near_Jump), 0xFFF60222(Code_Near_Jump)
  FFF60256  3F6803            rtsd    #0Ch, r6-r8
