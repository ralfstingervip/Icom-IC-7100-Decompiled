; ============================================================================
; Function: sub_FFF6200A
; Address:  0xFFF6200A - 0xFFF62086 (size=124 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF62004 (sub_FFF61FDE) [Code_Near_Call]
;   <- 0xFFF6223E (sub_FFF62218) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5B952 (sub_FFF5B952) [Code_Near_Call]
;   -> 0xFFF5B8E1 (sub_FFF5B8E1) [Code_Near_Call]
; ============================================================================

sub_FFF6200A:
  ; XREF IN: 0xFFF62004(Code_Near_Call), 0xFFF6223E(Code_Near_Call)
  FFF6200A  6E67              pushm   r6-r7
  FFF6200C  60C0              sub     #0Ch, sp
  FFF6200E  EF16              mov.l   r1, r6
  FFF62010  EF01              mov.l   sp, r1
  FFF62012  EF37              mov.l   r3, r7
  FFF62014  053E99FF          bsr.a   sub_FFF5B952  ; XREF OUT: 0xFFF5B952:sub_FFF5B952
  FFF62018  6603              mov.l   #0, r3
  FFF6201A  0A                bra.s   loc_FFF62024  ; XREF OUT: 0xFFF62024:loc_FFF62024
loc_FFF6201B:
  ; XREF IN: 0xFFF6202E(Code_Near_Jump)
  FFF6201B  6113              cmp     #1, r3
  FFF6201D  2813              bge.b   loc_FFF62030  ; XREF OUT: 0xFFF62030:loc_FFF62030
  FFF6201F  F84420            mov.b   #20h, [r4] ; ' '
  FFF62022  6213              add     #1, r3
loc_FFF62024:
  ; XREF IN: 0xFFF6201A(Code_Near_Jump)
  FFF62024  5B33              movu.b  r3, r3
  FFF62026  FF2403            add     sp, r3, r4
  FFF62029  5845              movu.b  [r4], r5
  FFF6202B  755530            cmp     #30h, r5 ; '0'
  FFF6202E  20ED              beq.b   loc_FFF6201B  ; XREF OUT: 0xFFF6201B:loc_FFF6201B
loc_FFF62030:
  ; XREF IN: 0xFFF6201D(Code_Near_Jump)
  FFF62030  D006              mov.w   0Ch+var_C[sp], [r6]
  FFF62032  716403            add     #3, r6, r4
  FFF62035  D10401            mov.w   0Ch+var_A[sp], [r4]
  FFF62038  716106            add     #6, r6, r1
  FFF6203B  710204            add     #0Ch+var_8, sp, r2
  FFF6203E  6633              mov.l   #3, r3
  FFF62040  7F8F              smovf
  FFF62042  EF01              mov.l   sp, r1
  FFF62044  C506080A          mov.b   0Ch+var_4[sp], 0Ah[r6]
  FFF62048  EF72              mov.l   r7, r2
  FFF6204A  059798FF          bsr.a   sub_FFF5B8E1  ; XREF OUT: 0xFFF5B8E1:sub_FFF5B8E1
  FFF6204E  6603              mov.l   #0, r3
  FFF62050  0A                bra.s   loc_FFF6205A  ; XREF OUT: 0xFFF6205A:loc_FFF6205A
loc_FFF62051:
  ; XREF IN: 0xFFF62064(Code_Near_Jump)
  FFF62051  6123              cmp     #2, r3
  FFF62053  2813              bge.b   loc_FFF62066  ; XREF OUT: 0xFFF62066:loc_FFF62066
  FFF62055  F84420            mov.b   #20h, [r4] ; ' '
  FFF62058  6213              add     #1, r3
loc_FFF6205A:
  ; XREF IN: 0xFFF62050(Code_Near_Jump)
  FFF6205A  5B33              movu.b  r3, r3
  FFF6205C  FF2403            add     sp, r3, r4
  FFF6205F  5845              movu.b  [r4], r5
  FFF62061  755530            cmp     #30h, r5 ; '0'
  FFF62064  20ED              beq.b   loc_FFF62051  ; XREF OUT: 0xFFF62051:loc_FFF62051
loc_FFF62066:
  ; XREF IN: 0xFFF62053(Code_Near_Jump)
  FFF62066  71610C            add     #0Ch, r6, r1
  FFF62069  EF02              mov.l   sp, r2
  FFF6206B  6633              mov.l   #3, r3
  FFF6206D  7F8F              smovf
  FFF6206F  710303            add     #0Ch+var_9, sp, r3
  FFF62072  D43608            mov.w   [r3], 10h[r6]
  FFF62075  716113            add     #13h, r6, r1
  FFF62078  710205            add     #0Ch+var_7, sp, r2
  FFF6207B  6633              mov.l   #3, r3
  FFF6207D  7F8F              smovf
  FFF6207F  C5060917          mov.b   0Ch+var_3[sp], 17h[r6]
  FFF62083  3F6705            rtsd    #14h, r6-r7
