; ============================================================================
; Function: sub_FFF3205F
; Address:  0xFFF3205F - 0xFFF3207C (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31CA6 (sub_FFF31C77) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF31FF9 (sub_FFF31FF9) [Code_Near_Call]
; ============================================================================

sub_FFF3205F:
  ; XREF IN: 0xFFF31CA6(Code_Near_Call)
  FFF3205F  6040              sub     #4, sp
  FFF32061  EC25              mov.l   [r2], r5
  FFF32063  C5201002          mov.b   10h[r2], 4+var_2[sp]
  FFF32067  C5200C01          mov.b   0Ch[r2], 4+var_3[sp]
  FFF3206B  C050              mov.b   [r5], 4+var_4[sp]
  FFF3206D  711302            add     #2, r1, r3
  FFF32070  6231              add     #3, r1
  FFF32072  754464            mov.l   #64h, r4 ; 'd'
  FFF32075  6642              mov.l   #4, r2
  FFF32077  3982FF            bsr.w   sub_FFF31FF9  ; XREF OUT: 0xFFF31FF9:sub_FFF31FF9
  FFF3207A  6701              rtsd    #1
