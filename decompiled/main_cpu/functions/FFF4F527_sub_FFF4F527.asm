; ============================================================================
; Function: sub_FFF4F527
; Address:  0xFFF4F527 - 0xFFF4F55D (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A35F (sub_FFF4A2C6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54E45 (sub_FFF54E45) [Code_Near_Call]
; ============================================================================

sub_FFF4F527:
  ; XREF IN: 0xFFF4A35F(Code_Near_Call)
  FFF4F527  7EA6              push.l  r6
  FFF4F529  60C0              sub     #0Ch, sp
  FFF4F52B  5B22              movu.b  r2, r2
  FFF4F52D  EF16              mov.l   r1, r6
  FFF4F52F  6102              cmp     #0, r2
  FFF4F531  201B              beq.b   loc_FFF4F54C  ; XREF OUT: 0xFFF4F54C:loc_FFF4F54C
  FFF4F533  EF01              mov.l   sp, r1
  FFF4F535  05105900          bsr.a   sub_FFF54E45  ; XREF OUT: 0xFFF54E45:sub_FFF54E45
  FFF4F539  E006              mov.l   0Ch+var_C[sp], [r6]
  FFF4F53B  6246              add     #4, r6
  FFF4F53D  75452E            mov.l   #2Eh, r5 ; '.'
  FFF4F540  FD2065            mov.b   r5, [r6+]
  FFF4F543  D10602            mov.w   0Ch+var_8[sp], [r6]
  FFF4F546  C5060802          mov.b   0Ch+var_4[sp], 2[r6]
  FFF4F54A  2E0E              bra.b   loc_FFF4F558  ; XREF OUT: 0xFFF4F558:loc_FFF4F558
loc_FFF4F54C:
  ; XREF IN: 0xFFF4F531(Code_Near_Jump)
  FFF4F54C  FB22080C0000      mov.l   #byte_C08, r2  ; XREF OUT: 0x00000C08:byte_C08
  FFF4F552  6683              mov.l   #8, r3
  FFF4F554  EF61              mov.l   r6, r1
  FFF4F556  7F8F              smovf
loc_FFF4F558:
  ; XREF IN: 0xFFF4F54A(Code_Near_Jump)
  FFF4F558  6681              mov.l   #8, r1
  FFF4F55A  3F6604            rtsd    #10h, r6-r6
