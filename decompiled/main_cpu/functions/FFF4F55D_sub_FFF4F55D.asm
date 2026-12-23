; ============================================================================
; Function: sub_FFF4F55D
; Address:  0xFFF4F55D - 0xFFF4F59B (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A376 (sub_FFF4A2C6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54E4F (sub_FFF54E4F) [Code_Near_Call]
; ============================================================================

sub_FFF4F55D:
  ; XREF IN: 0xFFF4A376(Code_Near_Call)
  FFF4F55D  7EA6              push.l  r6
  FFF4F55F  60C0              sub     #0Ch, sp
  FFF4F561  5B22              movu.b  r2, r2
  FFF4F563  EF16              mov.l   r1, r6
  FFF4F565  6102              cmp     #0, r2
  FFF4F567  2023              beq.b   loc_FFF4F58A  ; XREF OUT: 0xFFF4F58A:loc_FFF4F58A
  FFF4F569  EF01              mov.l   sp, r1
  FFF4F56B  05E45800          bsr.a   sub_FFF54E4F  ; XREF OUT: 0xFFF54E4F:sub_FFF54E4F
  FFF4F56F  EF02              mov.l   sp, r2
  FFF4F571  6653              mov.l   #5, r3
  FFF4F573  EF61              mov.l   r6, r1
  FFF4F575  7F8F              smovf
  FFF4F577  6256              add     #5, r6
  FFF4F579  75452E            mov.l   #2Eh, r5 ; '.'
  FFF4F57C  FD2065            mov.b   r5, [r6+]
  FFF4F57F  710405            add     #0Ch+var_7, sp, r4
  FFF4F582  D046              mov.w   [r4], [r6]
  FFF4F584  C5060902          mov.b   0Ch+var_3[sp], 2[r6]
  FFF4F588  2E0E              bra.b   loc_FFF4F596  ; XREF OUT: 0xFFF4F596:loc_FFF4F596
loc_FFF4F58A:
  ; XREF IN: 0xFFF4F567(Code_Near_Jump)
  FFF4F58A  FB22100C0000      mov.l   #byte_C10, r2  ; XREF OUT: 0x00000C10:byte_C10
  FFF4F590  6693              mov.l   #9, r3
  FFF4F592  EF61              mov.l   r6, r1
  FFF4F594  7F8F              smovf
loc_FFF4F596:
  ; XREF IN: 0xFFF4F588(Code_Near_Jump)
  FFF4F596  6691              mov.l   #9, r1
  FFF4F598  3F6604            rtsd    #10h, r6-r6
