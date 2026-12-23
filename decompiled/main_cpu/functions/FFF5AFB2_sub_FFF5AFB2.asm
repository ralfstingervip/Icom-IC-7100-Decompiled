; ============================================================================
; Function: sub_FFF5AFB2
; Address:  0xFFF5AFB2 - 0xFFF5AFE0 (size=46 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF546C2 (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF54706 (sub_FFF54641) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5B1A0 (sub_FFF5B1A0) [Code_Near_Call]
; ============================================================================

sub_FFF5AFB2:
  ; XREF IN: 0xFFF546C2(Code_Near_Call), 0xFFF54706(Code_Near_Call)
  FFF5AFB2  7EA6              push.l  r6
  FFF5AFB4  B506              movu.b  arg_C[sp], r6
  FFF5AFB6  6040              sub     #4, sp
  FFF5AFB8  C306              mov.b   r6, 4+var_4[sp]
  FFF5AFBA  39E601            bsr.w   sub_FFF5B1A0  ; XREF OUT: 0xFFF5B1A0:sub_FFF5B1A0
  FFF5AFBD  6240              add     #4, sp
  FFF5AFBF  FB3288120000      mov.l   #byte_1288, r3  ; XREF OUT: 0x00001288:byte_1288
  FFF5AFC5  6106              cmp     #0, r6
  FFF5AFC7  12                beq.s   loc_FFF5AFD1  ; XREF OUT: 0xFFF5AFD1:loc_FFF5AFD1
  FFF5AFC8  B8B4              movu.w  4[r3], r4
  FFF5AFCA  A905              mov.l   arg_8[sp], r5
  FFF5AFCC  D354              mov.w   r4, [r5]
  FFF5AFCE  3F6601            rtsd    #4, r6-r6
loc_FFF5AFD1:
  ; XREF IN: 0xFFF5AFC7(Code_Near_Jump)
  FFF5AFD1  EC34              mov.l   [r3], r4
  FFF5AFD3  A885              mov.l   arg_0[sp], r5
  FFF5AFD5  E354              mov.l   r4, [r5]
  FFF5AFD7  B1B4              movu.b  6[r3], r4
  FFF5AFD9  A88D              mov.l   arg_4[sp], r5
  FFF5AFDB  C354              mov.b   r4, [r5]
  FFF5AFDD  3F6601            rtsd    #4, r6-r6
