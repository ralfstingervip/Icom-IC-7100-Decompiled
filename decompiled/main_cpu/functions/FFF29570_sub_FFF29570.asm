; ============================================================================
; Function: sub_FFF29570
; Address:  0xFFF29570 - 0xFFF295C1 (size=81 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF295C1 (sub_FFF295C1) [Code_Near_Call]
;   <- 0xFFF3FCDE (sub_FFF0D4B4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
; ============================================================================

sub_FFF29570:
  ; XREF IN: 0xFFF295C1(Code_Near_Call), 0xFFF3FCDE(Code_Near_Call)
  FFF29570  6E69              pushm   r6-r9
  FFF29572  FB62C0C10000      mov.l   #byte_C1C0, r6  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF29578  6607              mov.l   #0, r7
  FFF2957A  75491E            mov.l   #1Eh, r9
loc_FFF2957D:
  ; XREF IN: 0xFFF295BA(Code_Near_Jump)
  FFF2957D  EC61              mov.l   [r6], r1
  FFF2957F  6101              cmp     #0, r1
  FFF29581  2029              beq.b   loc_FFF295AA  ; XREF OUT: 0xFFF295AA:loc_FFF295AA
  FFF29583  4717              cmp     r1, r7
  FFF29585  2237              bgeu.b  loc_FFF295BC  ; XREF OUT: 0xFFF295BC:loc_FFF295BC
  FFF29587  6602              mov.l   #0, r2
  FFF29589  EF17              mov.l   r1, r7
  FFF2958B  05BD4FFE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF2958F  EF18              mov.l   r1, r8
  FFF29591  7C71              btst    #7, r1
  FFF29593  2129              bne.b   loc_FFF295BC  ; XREF OUT: 0xFFF295BC:loc_FFF295BC
  FFF29595  6246              add     #4, r6
  FFF29597  EC61              mov.l   [r6], r1
  FFF29599  4717              cmp     r1, r7
  FFF2959B  2421              bgtu.b  loc_FFF295BC  ; XREF OUT: 0xFFF295BC:loc_FFF295BC
  FFF2959D  6602              mov.l   #0, r2
  FFF2959F  EF17              mov.l   r1, r7
  FFF295A1  05A74FFE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF295A5  4781              cmp     r8, r1
  FFF295A7  2115              bne.b   loc_FFF295BC  ; XREF OUT: 0xFFF295BC:loc_FFF295BC
  FFF295A9  09                bra.s   loc_FFF295B2  ; XREF OUT: 0xFFF295B2:loc_FFF295B2
loc_FFF295AA:
  ; XREF IN: 0xFFF29581(Code_Near_Jump)
  FFF295AA  6246              add     #4, r6
  FFF295AC  EC65              mov.l   [r6], r5
  FFF295AE  6105              cmp     #0, r5
  FFF295B0  210C              bne.b   loc_FFF295BC  ; XREF OUT: 0xFFF295BC:loc_FFF295BC
loc_FFF295B2:
  ; XREF IN: 0xFFF295A9(Code_Near_Jump)
  FFF295B2  6019              sub     #1, r9
  FFF295B4  5B99              movu.b  r9, r9
  FFF295B6  6246              add     #4, r6
  FFF295B8  6109              cmp     #0, r9
  FFF295BA  2AC3              bgt.b   loc_FFF2957D  ; XREF OUT: 0xFFF2957D:loc_FFF2957D
loc_FFF295BC:
  ; XREF IN: 0xFFF29585(Code_Near_Jump), 0xFFF29593(Code_Near_Jump), 0xFFF2959B(Code_Near_Jump), 0xFFF295A7(Code_Near_Jump), 0xFFF295B0(Code_Near_Jump)
  FFF295BC  EF91              mov.l   r9, r1
  FFF295BE  3F6904            rtsd    #10h, r6-r9
